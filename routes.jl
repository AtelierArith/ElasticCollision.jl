using Genie.Router
using Plots

using .ParticlesController

route("/") do
    options = ParticlesController.animation_options(params(:maxT, ""), params(:num_particles, ""))
    ParticlesController.rendergif(; options...)
end
