-- Setup script

series = {
    longPlannerInputCurvature = {
        fmt_y = "..."
    },
    longPlannerUnfilteredInputCurvature = {
        fmt_y = "..."
    }
}
for k,v in pairs(series) do
    v.series = ScatterXY.new(k);
end


-- Update script
for _,v in pairs(series) do
    FillXYSeries(v, tracker_time)
end
