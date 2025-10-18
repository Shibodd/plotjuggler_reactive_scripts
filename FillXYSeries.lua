--[[
Fill an XY series.
tbl: the series metadata, containing the following fields:
     - series: the series to fill
     - fmt_y: the format string for the name of the Y timeseries (the first %d will be replaced with the value index)
     - fmt_x [optional]: the format string for the name of the X timeseries (the first %d will be replaced with the value index)
     - map [optional]: a callable which modifies each sample. It takes three arguments (x,y,stats) and returns new values for x,y which will be added to the plot.
timestamp: the timestamp at which to take the values.

Example:

Setup script:
my_series = {
    series = ScatterXY.new("my_series"),
    fmt_y = "/my_series/value%d",
    map = function (x, y, s) return (x - s.x0) * 0.1, y end
}

Update script:
FillXYSeries(my_series, tracker_time)

--]]
function FillXYSeries( tbl, timestamp )
  assert(tbl.series ~= nil)
  assert(tbl.fmt_y ~= nil)
  --- clear previous values
  tbl.series:clear()
  
  --- Append points to new_series
  index = 0
  
  stats = {};
  
  while(tbl.max_idx == nil or index < tbl.max_idx) do
    x = index;
    -- if not nil, get the X coordinate from a series
    if tbl.fmt_x ~= nil then
      series_x = TimeseriesView.find( string.format(tbl.fmt_x, index) )
      if series_x == nil then break end
      x = series_x:atTime(timestamp)
    end
    
    if stats.x0 == nil then stats.x0 = x end
    
    series_y = TimeseriesView.find( string.format(tbl.fmt_y, index) )
    if series_y == nil then break end 
    y = series_y:atTime(timestamp)
    
    if stats.y0 == nil then stats.y0 = y end
    
    if tbl.map ~= nil then
        x,y = tbl.map(x, y, stats)
    end
    tbl.series:push_back(x,y)
    index = index+1
  end
end
