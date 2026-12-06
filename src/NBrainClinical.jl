module NBrainClinical

export angle_vertex_deg, compute_auroc, brier_score, validate_emirates_id

function angle_vertex_deg(a::Tuple{Float64,Float64}, v::Tuple{Float64,Float64}, c::Tuple{Float64,Float64})::Float64
    v1x, v1y = a[1] - v[1], a[2] - v[2]
    v2x, v2y = c[1] - v[1], c[2] - v[2]
    n1, n2 = hypot(v1x, v1y), hypot(v2x, v2y)
    (n1 == 0.0 || n2 == 0.0) && return 0.0
    cos_v = clamp((v1x * v2x + v1y * v2y) / (n1 * n2), -1.0, 1.0)
    return acosd(cos_v)
end

function compute_auroc(y_true::AbstractVector{Int}, y_score::AbstractVector{Float64})::Float64
    ord = sortperm(y_score)
    n_pos = count(==(1), y_true)
    n_neg = length(y_true) - n_pos
    (n_pos == 0 || n_neg == 0) && error("AUROC requires both classes")
    rank_sum = 0.0
    for (rank, idx) in enumerate(ord)
        y_true[idx] == 1 && (rank_sum += rank)
    end
    return (rank_sum - n_pos * (n_pos + 1) / 2.0) / (n_pos * n_neg)
end

brier_score(y_true::AbstractVector{Int}, y_prob::AbstractVector{Float64})::Float64 =
    sum((y_prob[i] - y_true[i])^2 for i in eachindex(y_true)) / length(y_true)

function validate_emirates_id(raw::AbstractString)::Bool
    clean = replace(strip(raw), "-" => "")
    (length(clean) == 15 && startswith(clean, "784") && all(isdigit, clean)) || return false
    total, dbl = 0, false
    for ch in reverse(clean)
        d = Int(ch) - Int('0')
        if dbl
            d *= 2
            d > 9 && (d -= 9)
        end
        total += d
        dbl = !dbl
    end
    return (total % 10) == 0
end

end
