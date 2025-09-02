class Groupedweather {
  int min;
  int max;
  String description;
  String icon;
  String day;

  Groupedweather(
    this.min,
    this.max,
    this.description,
    this.icon,
    this.day
  );

  String minAndMax() => "Min: ${(min -273.15).toStringAsFixed(1)}°C - Max: ${(max -273.15).toStringAsFixed(1)}°C";
  
}