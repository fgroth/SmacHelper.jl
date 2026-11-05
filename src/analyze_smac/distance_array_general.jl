
"""
    radius_array_map(map::String; kwargs...)

Return the Matrix containing the distance from the center.

See [`radius_array_map_fits`](@ref) and [`radius_array_map_wcs`](@ref).
"""
function radius_array_map(map::String;
                          pixel_scale::Real=-1, total_size::Real=-1, # radius_array_map_fits kwargs
                          angular_diameter_distance::Float64=-1.0, radec_center::Union{Nothing,Tuple{<:Real,<:Real}}=nothing # radius_array_map_wcs kwargs
                          )
    FITS(map) do f
        if check_wcs_format(f[find_maps_index(f)])
            return radius_array_map_wcs(f ; angular_diameter_distance=angular_diameter_distance, radec_center=radec_center)
        else
            return radius_array_map_fits(f ; pixel_scale=pixel_scale, total_size=total_size)
        end
    end
end
"""
    radius2_array_map(map::String; kwargs...)

Return the Matrix containing the squared distance from the center.

See [`radius2_array_map_fits`](@ref) and [`radius2_array_map_wcs`](@ref).
"""
function radius2_array_map(map::String;
                           pixel_scale::Real=-1, total_size::Real=-1, # radius_array_map_fits kwargs
                           angular_diameter_distance::Float64=-1.0, radec_center::Union{Nothing,Tuple{<:Real,<:Real}}=nothing # radius_array_map_wcs kwargs
                           )
    FITS(map) do f
        if check_wcs_format(f[find_maps_index(f)])
            return radius2_array_map_wcs(f ; angular_diameter_distance=angular_diameter_distance, radec_center=radec_center)
        else
            return radius2_array_map_fits(f ; pixel_scale=pixel_scale, total_size=total_size)
        end
    end
end
