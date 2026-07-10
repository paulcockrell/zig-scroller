const std = @import("std");
const ecs = @import("../../engine/ecs.zig");
const World = @import("../game.zig").World;

pub const MAX_HEALTH: i32 = 1;

pub const AnimationState = enum {
    idle, // only used in main menu scene
    running,
    dead,
};

pub const idle_clip = ecs.AnimationClip{
    .row = 1,
    .frame_count = 8,
    .frame_duration = 0.1,
    .frame_width = 84,
    .frame_height = 60,
};

pub const running_clip = ecs.AnimationClip{
    .row = 0,
    .frame_count = 4,
    .frame_duration = 0.1,
    .frame_width = 84,
    .frame_height = 60,
};

pub const dead_clip = ecs.AnimationClip{
    .row = 2,
    .frame_count = 4,
    .frame_duration = 0.1,
    .frame_width = 84,
    .frame_height = 60,
};

pub fn spawn(world: *World) !void {
    const ent = world.ecs.createEntity();
    const x = if (world.ecs.enemies.count() == 0)
        (@as(f32, @floatFromInt(world.game.screen_width)) * 2.0 / 3.0) - (idle_clip.frame_width / 2.0)
    else
        @as(f32, @floatFromInt(world.game.screen_width + world.game.rng(0, 1000)));

    const y = world.game.groundY() - idle_clip.frame_height;

    try world.ecs.enemies.put(
        ent,
        ecs.EnemyState.idle,
    );
    try world.ecs.animations.put(
        ent,
        .{
            .clip = &idle_clip,
            .frame_idx = 0,
            .timer = 0.0,
        },
    );
    try world.ecs.positions.put(
        ent,
        .{ .x = @round(x), .y = @round(y) },
    );
    try world.ecs.velocities.put(
        ent,
        .{ .dx = 2.5, .dy = 0.0 },
    );
    try world.ecs.dimensions.put(
        ent,
        .{ .width = idle_clip.frame_width, .height = idle_clip.frame_height },
    );
    try world.ecs.health.put(
        ent,
        MAX_HEALTH,
    );
}
