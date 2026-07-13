using PyPlot
using PyCall

"""
    plot_rvir_circle(ax::PyCall.PyObject; half_imsize_rvir::Union{Real,Tuple{<:Real,<:Real}})

Plot a circle / ellipse indicating the size of the virial radius.
"""
function plot_rvir_circle(ax::PyCall.PyObject; half_imsize_rvir::Union{Real,Tuple{<:Real,<:Real}})
    x_axis_limits = ax.get_xlim()
    y_axis_limits = ax.get_ylim()
    x_length = maximum(x_axis_limits) - minimum(x_axis_limits)
    y_length = maximum(y_axis_limits) - minimum(y_axis_limits)
    x_center = 0.5*sum(x_axis_limits)
    y_center = 0.5*sum(y_axis_limits)
    center = (x_center, y_center)

    if half_imsize_rvir == 0
        return
    end

    if isa(half_imsize_rvir,Real) && x_length==y_length
        # circle of rvir
        ax.add_patch(matplotlib.patches.Circle(center,0.5 * x_length / half_imsize_rvir,
                                               fill=false,color="gray",linestyle="dashed"))
    else
        # image is distorted, need to plot an ellipse of rvir
        width_height = (x_length,y_length) ./ half_imsize_rvir
        ax.add_patch(matplotlib.patches.Ellipse(center,width_height[1],width_height[2],
                                                fill=false,color="gray",linestyle="dashed"))
    end

end
