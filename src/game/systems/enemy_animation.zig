const std = @import("std");
const raylib = @import("raylib");
const ecs = @import("../../engine/ecs.zig");
const enemy = @import("../entities/enemy.zig");
const collision = @import("../systems/collision.zig");
const World = @import("../game.zig").World;
const AnimationState = enemy.AnimationState;

pub fn system(world: *World) void {
    var it = world.ecs.enemies.iterator();
    while (it.next()) |entry| {
        const ent = entry.key_ptr.*;

        updateAnimation(
            world,
            ent,
        );
    }
}

fn updateAnimation(world: *World, ent: ecs.Entity) void {
    const anim_state = determineAnimationState(world, ent);
    const anim = world.ecs.animations.getPtr(ent) orelse return;

    switch (anim_state) {
        .idle => setClip(anim, &enemy.idle_clip),
        .running => setClip(anim, &enemy.running_clip),
    }
}

fn determineAnimationState(world: *World, ent: ecs.Entity) AnimationState {
    const vel = world.ecs.velocities.getPtr(ent) orelse return .idle;

    if (vel.dx == 0.0) return .idle;

    return .running;
}

fn setClip(anim: *ecs.Animation, clip: *const ecs.AnimationClip) void {
    if (anim.clip == clip) return;

    anim.clip = clip;
    anim.frame_idx = 0;
    anim.timer = 0.0;
}
