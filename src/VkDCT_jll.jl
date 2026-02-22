# Use baremodule to shave off a few KB from the serialized `.ji` file
baremodule VkDCT_jll
using Base
using Base: UUID
using LazyArtifacts
Base.include(@__MODULE__, joinpath("..", ".pkg", "platform_augmentation.jl"))
import JLLWrappers

JLLWrappers.@generate_main_file_header("VkDCT")
JLLWrappers.@generate_main_file("VkDCT", Base.UUID("480b0143-c4e9-5ffc-bbe4-91f6a1b763ab"))
end  # module VkDCT_jll
