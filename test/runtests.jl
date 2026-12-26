using ElasticCollision
using GeometryObjects
using Test

include(joinpath(@__DIR__, "..", "app", "resources", "particles", "ParticlesController.jl"))
using .ParticlesController: CollisionSystem, animation_options, has_contact, move!

@testset "Animation settings" begin
    @test animation_options("300", "60") == (maxT = 300, num_particles = 60)
    @test animation_options("", "") == (maxT = 100, num_particles = 30)
    @test animation_options("oops", "1") == (maxT = 100, num_particles = 1)
    @test animation_options("1", "1.5") == (maxT = 1, num_particles = 30)
    @test animation_options("0", "-1") == (maxT = 1, num_particles = 1)
    @test animation_options("1001", "101") == (maxT = 1000, num_particles = 100)
end

@testset "Boundary reflections" begin
    sys = CollisionSystem()
    for sign in (-1, 1)
        pt = Point2D(sign * 7.0, sign * 3.0)
        v = Velocity2D(sign * 0.75, sign * 0.75)
        move!(sys, pt, v, 0.5)
        @test (pt.x, pt.y) == (sign * 7.25, sign * 3.25)
        @test (v.x, v.y) == (-sign * 0.75, -sign * 0.75)
    end
    pt = Point2D(0.0, 0.0)
    v = Velocity2D(1.0, -2.0)
    move!(sys, pt, v, 0.5, 0.25)
    @test (pt.x, pt.y) == (0.25, -0.5)
    @test (v.x, v.y) == (1.0, -2.0)
end

@testset "Particle contact" begin
    circle = Circle2D(Point2D(0.0, 0.0), 1.0)
    @test has_contact(circle, Circle2D(Point2D(1.0, 0.0), 0.5))
    @test has_contact(circle, Circle2D(Point2D(1.5, 0.0), 0.5))
    @test !has_contact(circle, Circle2D(Point2D(1.6, 0.0), 0.5))
end
