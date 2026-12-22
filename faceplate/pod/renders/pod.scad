// Written by tools/render_faceplate.ts (mise run faceplate): don't edit. Preview (F5) keeps the colors.
$fn = 64;
union()
{
  color(c = "gold", alpha = 1)
  {
    difference()
    {
      union()
      {
        difference()
        {
          union()
          {
            difference()
            {
              union()
              {
                translate(v = [0, 0, 0])
                {
                  cylinder(h = 2.2, r = 36.5, center = false);
                }
                translate(v = [0, 0, 2.1900000000000004])
                {
                  cylinder(h = 5.01, r1 = 36.5, r2 = 41.5, center = false);
                }
                translate(v = [0, 0, 7.19])
                {
                  cylinder(h = 17.31, r = 41.5, center = false);
                }
                rotate(a = [0, 0, 0], v = undef)
                {
                  translate(v = [41, -1.5, 22])
                  {
                    cube(size = [2, 3, 2.5], center = false);
                  }
                }
                rotate(a = [0, 0, 180], v = undef)
                {
                  translate(v = [41, -1.5, 22])
                  {
                    cube(size = [2, 3, 2.5], center = false);
                  }
                }
              }
              union()
              {
                translate(v = [0, 0, 5.4])
                {
                  cylinder(h = 1.8099999999999996, r1 = 37.7, r2 = 39.5, center = false);
                }
                translate(v = [0, 0, 7.2])
                {
                  cylinder(h = 18.3, r = 39.5, center = false);
                }
              }
            }
            translate(v = [0, -24.7, 0])
            {
              rotate(a = [0, 0, 180], v = undef)
              {
                translate(v = [0, 74, 0])
                {
                  union()
                  {
                    translate(v = [-4.875, -81.9, 5.390000000000001])
                    {
                      cylinder(h = 0.6099999999999997, r = 2.5, center = false);
                    }
                    translate(v = [-4.875, -66.1, 5.390000000000001])
                    {
                      cylinder(h = 0.6099999999999997, r = 2.5, center = false);
                    }
                    translate(v = [8.875, -81.9, 5.390000000000001])
                    {
                      cylinder(h = 0.6099999999999997, r = 2.5, center = false);
                    }
                    translate(v = [8.875, -66.1, 5.390000000000001])
                    {
                      cylinder(h = 0.6099999999999997, r = 2.5, center = false);
                    }
                  }
                }
              }
            }
            intersection()
            {
              union()
              {
                translate(v = [-37.5, -3, 5.390000000000001])
                {
                  cube(size = [3.799999999999997, 6, 1.3099999999999996], center = false);
                }
                translate(v = [33.7, -3, 5.390000000000001])
                {
                  cube(size = [3.799999999999997, 6, 1.3099999999999996], center = false);
                }
              }
              union()
              {
                translate(v = [0, 0, 0])
                {
                  cylinder(h = 2.2, r = 36.5, center = false);
                }
                translate(v = [0, 0, 2.1900000000000004])
                {
                  cylinder(h = 5.01, r1 = 36.5, r2 = 41.5, center = false);
                }
                translate(v = [0, 0, 7.19])
                {
                  cylinder(h = 17.31, r = 41.5, center = false);
                }
                rotate(a = [0, 0, 0], v = undef)
                {
                  translate(v = [41, -1.5, 22])
                  {
                    cube(size = [2, 3, 2.5], center = false);
                  }
                }
                rotate(a = [0, 0, 180], v = undef)
                {
                  translate(v = [41, -1.5, 22])
                  {
                    cube(size = [2, 3, 2.5], center = false);
                  }
                }
              }
            }
          }
          translate(v = [29, 3.4, 0])
          {
            rotate(a = [0, 0, -90], v = undef)
            {
              union()
              {
                union()
                {
                  translate(v = [-16, -49, -1])
                  {
                    cube(size = [32, 42.5, 2.21], center = false);
                  }
                  hull()
                  {
                    translate(v = [-16.8, -49.8, -1])
                    {
                      cube(size = [33.6, 44.099999999999994, 1], center = false);
                    }
                    translate(v = [-16, -49, 0.8])
                    {
                      cube(size = [32, 42.5, 0.010000000000000009], center = false);
                    }
                  }
                }
                union()
                {
                  translate(v = [-17.900000000000002, -53.8, 1.2])
                  {
                    cube(size = [35.800000000000004, 49.599999999999994, 5.2], center = false);
                  }
                  translate(v = [-19.05, -58.3, 4.2])
                  {
                    cube(size = [38.1, 58.599999999999994, 2.2], center = false);
                  }
                  translate(v = [-10.3, -58.3, 2.7])
                  {
                    cube(size = [20.6, 4.509999999999998, 3.7], center = false);
                  }
                  translate(v = [-10.3, -4.21, 2.7])
                  {
                    cube(size = [20.6, 4.51, 3.7], center = false);
                  }
                }
              }
            }
          }
          translate(v = [0, -24.7, 0])
          {
            rotate(a = [0, 0, 180], v = undef)
            {
              translate(v = [0, 74, 0])
              {
                union()
                {
                  union()
                  {
                    translate(v = [0, -74, -1])
                    {
                      cylinder(h = 7.4, r = 3.8, center = false);
                    }
                    translate(v = [-6.55, -80.55, 1])
                    {
                      cube(size = [13.1, 13.099999999999994, 6], center = false);
                    }
                  }
                  translate(v = [11.5, -80.35, 4.5])
                  {
                    cube(size = [3, 12.699999999999989, 2.5], center = false);
                  }
                }
              }
            }
          }
          union()
          {
            translate(v = [-19.588457268119896, -27.142562584220403, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [19.588457268119896, -27.142562584220403, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [-21.547302994931883, -23.749742261192853, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [21.547302994931886, -23.749742261192853, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [-23.506148721743873, -20.356921938165303, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [-19.588457268119896, -20.356921938165303, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [19.588457268119896, -20.356921938165303, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [23.506148721743873, -20.356921938165303, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [-19.588457268119896, 27.142562584220403, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [-15.670765814495915, 27.142562584220403, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [-11.753074360871937, 27.142562584220403, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [-7.835382907247958, 27.142562584220403, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [-3.917691453623979, 27.142562584220403, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [0, 27.142562584220403, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [3.917691453623979, 27.142562584220403, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [7.835382907247958, 27.142562584220403, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [11.753074360871937, 27.142562584220403, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [15.670765814495915, 27.142562584220403, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [19.588457268119896, 27.142562584220403, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [-13.711920087683925, 30.535382907247953, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [-9.794228634059948, 30.535382907247953, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [-5.876537180435968, 30.535382907247953, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [-1.9588457268119894, 30.535382907247953, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [1.9588457268119894, 30.535382907247953, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [5.876537180435968, 30.535382907247953, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [9.794228634059948, 30.535382907247953, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
            translate(v = [13.711920087683925, 30.535382907247953, -1])
            {
              rotate(a = [0, 0, 30], v = undef)
              {
                cylinder(h = 7.4, r = 1.8, center = false, $fn = 6);
              }
            }
          }
          union()
          {
            rotate(a = [0, 0, 90], v = undef)
            {
              translate(v = [38.2, 0, 14.5])
              {
                rotate(a = [0, 90, 0], v = undef)
                {
                  cylinder(h = 4.299999999999997, r = 1.7, center = false);
                }
              }
            }
            rotate(a = [0, 0, 210], v = undef)
            {
              translate(v = [38.2, 0, 14.5])
              {
                rotate(a = [0, 90, 0], v = undef)
                {
                  cylinder(h = 4.299999999999997, r = 1.7, center = false);
                }
              }
            }
            rotate(a = [0, 0, 330], v = undef)
            {
              translate(v = [38.2, 0, 14.5])
              {
                rotate(a = [0, 90, 0], v = undef)
                {
                  cylinder(h = 4.299999999999997, r = 1.7, center = false);
                }
              }
            }
          }
          union()
          {
            rotate(a = [0, 0, 90], v = undef)
            {
              translate(v = [40.2, 0, 14.5])
              {
                rotate(a = [0, 90, 0], v = undef)
                {
                  cylinder(h = 1.3099999999999952, r1 = 1.7, r2 = 3, center = false);
                }
              }
            }
            rotate(a = [0, 0, 210], v = undef)
            {
              translate(v = [40.2, 0, 14.5])
              {
                rotate(a = [0, 90, 0], v = undef)
                {
                  cylinder(h = 1.3099999999999952, r1 = 1.7, r2 = 3, center = false);
                }
              }
            }
            rotate(a = [0, 0, 330], v = undef)
            {
              translate(v = [40.2, 0, 14.5])
              {
                rotate(a = [0, 90, 0], v = undef)
                {
                  cylinder(h = 1.3099999999999952, r1 = 1.7, r2 = 3, center = false);
                }
              }
            }
          }
        }
        union()
        {
          translate(v = [-26.5, -11.85, 4.19])
          {
            cylinder(h = 2.71, r = 1.2, center = false);
          }
          translate(v = [-26.5, 18.65, 4.19])
          {
            cylinder(h = 2.71, r = 1.2, center = false);
          }
          translate(v = [26.5, -11.85, 4.19])
          {
            cylinder(h = 2.71, r = 1.2, center = false);
          }
          translate(v = [26.5, 18.65, 4.19])
          {
            cylinder(h = 2.71, r = 1.2, center = false);
          }
        }
        translate(v = [0, -24.7, 0])
        {
          rotate(a = [0, 0, 180], v = undef)
          {
            translate(v = [0, 74, 0])
            {
              union()
              {
                translate(v = [-4.875, -66.1, 5.99])
                {
                  cylinder(h = 3.1099999999999994, r = 1.2, center = false);
                }
                translate(v = [8.875, -66.1, 5.99])
                {
                  cylinder(h = 3.1099999999999994, r = 1.2, center = false);
                }
              }
            }
          }
        }
      }
      translate(v = [0, -60, -10])
      {
        cube(size = [60, 120, 210], center = false);
      }
    }
  }
  color(c = "silver", alpha = 1)
  {
    difference()
    {
      difference()
      {
        union()
        {
          difference()
          {
            union()
            {
              translate(v = [0, 0, 12])
              {
                cylinder(h = 5, r = 39.2, center = false);
              }
              translate(v = [0, 0, 16.99])
              {
                cylinder(h = 13.210000000000004, r1 = 39.2, r2 = 26, center = false);
              }
              translate(v = [0, 0, 30.19])
              {
                cylinder(h = 51.31, r = 26, center = false);
              }
            }
            union()
            {
              translate(v = [0, 0, 11])
              {
                cylinder(h = 9.210000000000004, r = 33.2, center = false);
              }
              translate(v = [0, 0, 20.200000000000003])
              {
                cylinder(h = 8.800000000000004, r1 = 33.2, r2 = 24.4, center = false);
              }
              translate(v = [0, 0, 28.990000000000006])
              {
                cylinder(h = 50.00999999999999, r = 24.4, center = false);
              }
            }
          }
          translate(v = [-24.9, -3.1, 29.000000000000007])
          {
            cube(size = [1.8999999999999986, 1.2, 50.01], center = false);
          }
          translate(v = [-24.9, 1.9000000000000001, 29.000000000000007])
          {
            cube(size = [1.8999999999999986, 1.2, 50.01], center = false);
          }
          translate(v = [23, -3.1, 29.000000000000007])
          {
            cube(size = [1.8999999999999986, 1.2, 50.01], center = false);
          }
          translate(v = [23, 1.9000000000000001, 29.000000000000007])
          {
            cube(size = [1.8999999999999986, 1.2, 50.01], center = false);
          }
        }
        translate(v = [-6, 2.3, 78])
        {
          cube(size = [12, 11.600000000000001, 4.5], center = false);
        }
        translate(v = [0, -11.2, 78])
        {
          cylinder(h = 4.5, r = 3.5, center = false);
        }
        union()
        {
          translate(v = [-3.917691453623979, -20.356921938165303, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [0, -20.356921938165303, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [3.917691453623979, -20.356921938165303, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-9.794228634059948, -16.964101615137753, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [9.794228634059948, -16.964101615137753, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-15.670765814495915, -13.571281292110202, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-11.753074360871937, -13.571281292110202, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-7.835382907247958, -13.571281292110202, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [7.835382907247958, -13.571281292110202, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [11.753074360871937, -13.571281292110202, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [15.670765814495915, -13.571281292110202, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-17.629611541307906, -10.178460969082652, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-13.711920087683925, -10.178460969082652, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-9.794228634059948, -10.178460969082652, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [9.794228634059948, -10.178460969082652, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [13.711920087683925, -10.178460969082652, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [17.629611541307906, -10.178460969082652, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-19.588457268119896, -6.785640646055101, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-15.670765814495915, -6.785640646055101, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-11.753074360871937, -6.785640646055101, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-7.835382907247958, -6.785640646055101, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [7.835382907247958, -6.785640646055101, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [11.753074360871937, -6.785640646055101, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [15.670765814495915, -6.785640646055101, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [19.588457268119896, -6.785640646055101, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-19.588457268119896, 6.785640646055101, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-15.670765814495915, 6.785640646055101, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-11.753074360871937, 6.785640646055101, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [11.753074360871937, 6.785640646055101, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [15.670765814495915, 6.785640646055101, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [19.588457268119896, 6.785640646055101, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-17.629611541307906, 10.178460969082652, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-13.711920087683925, 10.178460969082652, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-9.794228634059948, 10.178460969082652, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [9.794228634059948, 10.178460969082652, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [13.711920087683925, 10.178460969082652, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [17.629611541307906, 10.178460969082652, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-15.670765814495915, 13.571281292110202, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-11.753074360871937, 13.571281292110202, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [11.753074360871937, 13.571281292110202, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [15.670765814495915, 13.571281292110202, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-9.794228634059948, 16.964101615137753, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-5.876537180435968, 16.964101615137753, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-1.9588457268119894, 16.964101615137753, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [1.9588457268119894, 16.964101615137753, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [5.876537180435968, 16.964101615137753, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [9.794228634059948, 16.964101615137753, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-3.917691453623979, 20.356921938165303, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [0, 20.356921938165303, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [3.917691453623979, 20.356921938165303, 78])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 4.5, r = 1.8, center = false, $fn = 6);
            }
          }
        }
        union()
        {
          translate(v = [-5.876537180435968, -30.535382907247953, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-1.9588457268119894, -30.535382907247953, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [1.9588457268119894, -30.535382907247953, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [5.876537180435968, -30.535382907247953, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-11.753074360871937, -27.142562584220403, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-7.835382907247958, -27.142562584220403, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [7.835382907247958, -27.142562584220403, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [11.753074360871937, -27.142562584220403, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-17.629611541307906, -23.749742261192853, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [17.629611541307906, -23.749742261192853, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-23.506148721743873, -20.356921938165303, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-19.588457268119896, -20.356921938165303, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [19.588457268119896, -20.356921938165303, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [23.506148721743873, -20.356921938165303, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-25.46499444855586, -16.964101615137753, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [25.464994448555863, -16.964101615137753, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-27.42384017536785, -13.571281292110202, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [27.42384017536785, -13.571281292110202, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-29.38268590217984, -10.178460969082652, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [29.38268590217984, -10.178460969082652, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-27.42384017536785, -6.785640646055101, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [27.42384017536785, -6.785640646055101, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-29.38268590217984, -3.3928203230275504, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [29.38268590217984, -3.3928203230275504, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-29.38268590217984, 3.3928203230275504, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [29.38268590217984, 3.3928203230275504, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-27.42384017536785, 6.785640646055101, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [27.42384017536785, 6.785640646055101, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-29.38268590217984, 10.178460969082652, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [29.38268590217984, 10.178460969082652, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-27.42384017536785, 13.571281292110202, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [27.42384017536785, 13.571281292110202, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-25.46499444855586, 16.964101615137753, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [25.464994448555863, 16.964101615137753, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-23.506148721743873, 20.356921938165303, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-19.588457268119896, 20.356921938165303, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [19.588457268119896, 20.356921938165303, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [23.506148721743873, 20.356921938165303, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-17.629611541307906, 23.749742261192853, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [17.629611541307906, 23.749742261192853, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-11.753074360871937, 27.142562584220403, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-7.835382907247958, 27.142562584220403, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [7.835382907247958, 27.142562584220403, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [11.753074360871937, 27.142562584220403, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-5.876537180435968, 30.535382907247953, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [-1.9588457268119894, 30.535382907247953, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [1.9588457268119894, 30.535382907247953, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
          translate(v = [5.876537180435968, 30.535382907247953, 11])
          {
            rotate(a = [0, 0, 30], v = undef)
            {
              cylinder(h = 23.000000000000007, r = 1.8, center = false, $fn = 6);
            }
          }
        }
        union()
        {
          rotate(a = [0, 0, 90], v = undef)
          {
            translate(v = [32.2, 0, 14.5])
            {
              rotate(a = [0, 90, 0], v = undef)
              {
                cylinder(h = 8, r = 1.25, center = false);
              }
            }
          }
          rotate(a = [0, 0, 210], v = undef)
          {
            translate(v = [32.2, 0, 14.5])
            {
              rotate(a = [0, 90, 0], v = undef)
              {
                cylinder(h = 8, r = 1.25, center = false);
              }
            }
          }
          rotate(a = [0, 0, 330], v = undef)
          {
            translate(v = [32.2, 0, 14.5])
            {
              rotate(a = [0, 90, 0], v = undef)
              {
                cylinder(h = 8, r = 1.25, center = false);
              }
            }
          }
        }
      }
      translate(v = [0, -60, -10])
      {
        cube(size = [60, 120, 210], center = false);
      }
    }
  }
  color(c = "tomato", alpha = 1)
  {
    union()
    {
      rotate(a = [-90, 0, 0], v = undef)
      {
        difference()
        {
          union()
          {
            linear_extrude(height = 1.6, center = false, convexity = undef, twist = undef, slices = undef, scale = 1, $fn = 20)
            {
              polygon(points = [[17.60050506338834, -25.4], [28.5, -14.500505063388339], [28.5, -7], [38.7, -7], [38.7, -12], [32.7, -12], [32.7, -20.200000000000003], [23.9, -29.000000000000007], [23.9, -78.7], [-23.9, -78.7], [-23.9, -29.000000000000007], [-32.7, -20.200000000000003], [-32.7, -12], [-38.7, -12], [-38.7, -7], [-28.5, -7], [-28.5, -14.500505063388339], [-17.60050506338834, -25.4]], paths = undef, convexity = 1);
            }
            union()
            {
              difference()
              {
                union()
                {
                  translate(v = [-5.6, -28.400000000000006, 1.59])
                  {
                    cylinder(h = 6.01, r = 1.7, center = false);
                  }
                  translate(v = [5.6, -28.400000000000006, 1.59])
                  {
                    cylinder(h = 6.01, r = 1.7, center = false);
                  }
                  translate(v = [-5.6, -75.4, 1.59])
                  {
                    cylinder(h = 6.01, r = 1.7, center = false);
                  }
                  translate(v = [5.6, -75.4, 1.59])
                  {
                    cylinder(h = 6.01, r = 1.7, center = false);
                  }
                }
                translate(v = [-4.3, -79.7, 1.6])
                {
                  cube(size = [8.6, 79.7, 7], center = false);
                }
              }
              translate(v = [-5.6, -28.400000000000006, 7.59])
              {
                cylinder(h = 2.51, r = 0.8, center = false);
              }
              translate(v = [5.6, -28.400000000000006, 7.59])
              {
                cylinder(h = 2.51, r = 0.8, center = false);
              }
              translate(v = [-5.6, -75.4, 7.59])
              {
                cylinder(h = 1.6099999999999994, r = 0.8, center = false);
              }
              translate(v = [5.6, -75.4, 7.59])
              {
                cylinder(h = 1.6099999999999994, r = 0.8, center = false);
              }
            }
          }
          translate(v = [3.5, -73.7, -1])
          {
            cube(size = [2.5, 3, 3.6], center = false);
          }
          translate(v = [-6, -73.7, -1])
          {
            cube(size = [2.5, 3, 3.6], center = false);
          }
        }
      }
      rotate(a = [90, 0, 0], v = undef)
      {
        difference()
        {
          union()
          {
            linear_extrude(height = 1.6, center = false, convexity = undef, twist = undef, slices = undef, scale = 1, $fn = 20)
            {
              polygon(points = [[17.60050506338834, 25.4], [28.5, 14.500505063388339], [28.5, 7], [38.7, 7], [38.7, 12], [32.7, 12], [32.7, 20.200000000000003], [23.9, 29.000000000000007], [23.9, 78.7], [-23.9, 78.7], [-23.9, 29.000000000000007], [-32.7, 20.200000000000003], [-32.7, 12], [-38.7, 12], [-38.7, 7], [-28.5, 7], [-28.5, 14.500505063388339], [-17.60050506338834, 25.4]], paths = undef, convexity = 1);
            }
            union()
            {
              translate(v = [-11.5, 32.7, 1.59])
              {
                cylinder(h = 3.01, r = 3, center = false);
              }
              translate(v = [-11.5, 32.7, 4.59])
              {
                cylinder(h = 3.11, r = 1.45, center = false);
              }
              translate(v = [11.5, 32.7, 1.59])
              {
                cylinder(h = 3.01, r = 3, center = false);
              }
              translate(v = [11.5, 32.7, 4.59])
              {
                cylinder(h = 3.11, r = 1.45, center = false);
              }
              translate(v = [-11.5, 67.7, 1.59])
              {
                cylinder(h = 3.01, r = 3, center = false);
              }
              translate(v = [-11.5, 67.7, 4.59])
              {
                cylinder(h = 3.11, r = 1.45, center = false);
              }
              translate(v = [11.5, 67.7, 1.59])
              {
                cylinder(h = 3.01, r = 3, center = false);
              }
              translate(v = [11.5, 67.7, 4.59])
              {
                cylinder(h = 3.11, r = 1.45, center = false);
              }
            }
          }
          translate(v = [3.5, 70.7, -1])
          {
            cube(size = [2.5, 3, 3.6], center = false);
          }
          translate(v = [-6, 70.7, -1])
          {
            cube(size = [2.5, 3, 3.6], center = false);
          }
        }
      }
    }
  }
  union()
  {
    intersection()
    {
      translate(v = [29, 3.4, 0])
      {
        rotate(a = [0, 0, -90], v = undef)
        {
          union()
          {
            color(c = "black", alpha = 1)
            {
              translate(v = [-17.6, -53.5, 1.2])
              {
                cube(size = [35.2, 48.5, 3], center = false);
              }
            }
            color(c = "orangered", alpha = 1)
            {
              translate(v = [-15.5, -48.5, 1.15])
              {
                cube(size = [31, 41.5, 0.050000000000000044], center = false);
              }
            }
            color(c = "royalblue", alpha = 1)
            {
              translate(v = [-18.75, -58, 4.2])
              {
                cube(size = [37.5, 58, 1.2000000000000002], center = false);
              }
            }
            color(c = "goldenrod", alpha = 1)
            {
              translate(v = [-10, -3, 2.7])
              {
                cube(size = [20, 2, 1.5], center = false);
              }
            }
            color(c = "goldenrod", alpha = 1)
            {
              translate(v = [-10, -57, 2.7])
              {
                cube(size = [20, 2, 1.5], center = false);
              }
            }
            color(c = "black", alpha = 1)
            {
              translate(v = [-10.16, -3.27, 5.4])
              {
                cube(size = [20.32, 2.54, 2.5], center = false);
              }
            }
            color(c = "gold", alpha = 1)
            {
              union()
              {
                translate(v = [-9.21, -2.32, 2.7])
                {
                  cube(size = [0.6400000000000006, 0.6399999999999999, 11.2], center = false);
                }
                translate(v = [-6.67, -2.32, 2.7])
                {
                  cube(size = [0.6400000000000006, 0.6399999999999999, 11.2], center = false);
                }
                translate(v = [-4.13, -2.32, 2.7])
                {
                  cube(size = [0.6399999999999997, 0.6399999999999999, 11.2], center = false);
                }
                translate(v = [-1.59, -2.32, 2.7])
                {
                  cube(size = [0.6400000000000001, 0.6399999999999999, 11.2], center = false);
                }
                translate(v = [0.95, -2.32, 2.7])
                {
                  cube(size = [0.6400000000000001, 0.6399999999999999, 11.2], center = false);
                }
                translate(v = [3.49, -2.32, 2.7])
                {
                  cube(size = [0.6399999999999997, 0.6399999999999999, 11.2], center = false);
                }
                translate(v = [6.029999999999999, -2.32, 2.7])
                {
                  cube(size = [0.6400000000000006, 0.6399999999999999, 11.2], center = false);
                }
                translate(v = [8.57, -2.32, 2.7])
                {
                  cube(size = [0.6400000000000006, 0.6399999999999999, 11.2], center = false);
                }
              }
            }
            color(c = "dimgray", alpha = 1)
            {
              union()
              {
                translate(v = [-10.11, -3.22, 7.9])
                {
                  cube(size = [2.4399999999999986, 2.4400000000000004, 13.999999999999998], center = false);
                }
                translate(v = [-7.569999999999999, -3.22, 7.9])
                {
                  cube(size = [2.4399999999999995, 2.4400000000000004, 13.999999999999998], center = false);
                }
                translate(v = [-5.03, -3.22, 7.9])
                {
                  cube(size = [2.4400000000000004, 2.4400000000000004, 13.999999999999998], center = false);
                }
                translate(v = [-2.49, -3.22, 7.9])
                {
                  cube(size = [2.4400000000000004, 2.4400000000000004, 13.999999999999998], center = false);
                }
                translate(v = [0.05, -3.22, 7.9])
                {
                  cube(size = [2.4400000000000004, 2.4400000000000004, 13.999999999999998], center = false);
                }
                translate(v = [2.59, -3.22, 7.9])
                {
                  cube(size = [2.4400000000000004, 2.4400000000000004, 13.999999999999998], center = false);
                }
                translate(v = [5.13, -3.22, 7.9])
                {
                  cube(size = [2.4399999999999995, 2.4400000000000004, 13.999999999999998], center = false);
                }
                translate(v = [7.670000000000001, -3.22, 7.9])
                {
                  cube(size = [2.4399999999999986, 2.4400000000000004, 13.999999999999998], center = false);
                }
              }
            }
          }
        }
      }
      translate(v = [-50, -50, -1])
      {
        cube(size = [100, 100, 8.9], center = false);
      }
    }
    intersection()
    {
      translate(v = [0, -24.7, 0])
      {
        rotate(a = [0, 0, 180], v = undef)
        {
          translate(v = [0, 74, 0])
          {
            union()
            {
              color(c = "silver", alpha = 1)
              {
                translate(v = [-6.25, -80.25, 1])
                {
                  cube(size = [12.5, 12.5, 5], center = false);
                }
              }
              color(c = "darkgray", alpha = 1)
              {
                translate(v = [0, -74, -5])
                {
                  cylinder(h = 6, r = 3.5, center = false);
                }
              }
              color(c = "lightgray", alpha = 1)
              {
                translate(v = [0, -74, -20])
                {
                  cylinder(h = 15, r = 3, center = false);
                }
              }
              color(c = "midnightblue", alpha = 1)
              {
                translate(v = [-15, -83.25, 6])
                {
                  cube(size = [30, 18.5, 1.5999999999999996], center = false);
                }
              }
              color(c = "black", alpha = 1)
              {
                translate(v = [11.73, -80.35, 7.6])
                {
                  cube(size = [2.539999999999999, 12.699999999999989, 2.5], center = false);
                }
              }
              color(c = "gold", alpha = 1)
              {
                union()
                {
                  translate(v = [12.68, -79.39999999999999, 5])
                  {
                    cube(size = [0.6400000000000006, 0.6399999999999864, 6.42], center = false);
                  }
                  translate(v = [12.68, -76.86, 5])
                  {
                    cube(size = [0.6400000000000006, 0.6399999999999864, 6.42], center = false);
                  }
                  translate(v = [12.68, -74.32, 5])
                  {
                    cube(size = [0.6400000000000006, 0.6399999999999864, 6.42], center = false);
                  }
                  translate(v = [12.68, -71.77999999999999, 5])
                  {
                    cube(size = [0.6400000000000006, 0.6399999999999864, 6.42], center = false);
                  }
                  translate(v = [12.68, -69.24, 5])
                  {
                    cube(size = [0.6400000000000006, 0.6399999999999864, 6.42], center = false);
                  }
                }
              }
              color(c = "gold", alpha = 1)
              {
                union()
                {
                  translate(v = [12.68, -79.39999999999999, 10.78])
                  {
                    cube(size = [6.32, 0.6399999999999864, 0.6400000000000006], center = false);
                  }
                  translate(v = [12.68, -76.86, 10.78])
                  {
                    cube(size = [6.32, 0.6399999999999864, 0.6400000000000006], center = false);
                  }
                  translate(v = [12.68, -74.32, 10.78])
                  {
                    cube(size = [6.32, 0.6399999999999864, 0.6400000000000006], center = false);
                  }
                  translate(v = [12.68, -71.77999999999999, 10.78])
                  {
                    cube(size = [6.32, 0.6399999999999864, 0.6400000000000006], center = false);
                  }
                  translate(v = [12.68, -69.24, 10.78])
                  {
                    cube(size = [6.32, 0.6399999999999864, 0.6400000000000006], center = false);
                  }
                }
              }
              color(c = "dimgray", alpha = 1)
              {
                union()
                {
                  translate(v = [13, -80.3, 9.83])
                  {
                    cube(size = [14, 2.4399999999999977, 2.539999999999999], center = false);
                  }
                  translate(v = [13, -77.76, 9.83])
                  {
                    cube(size = [14, 2.4399999999999977, 2.539999999999999], center = false);
                  }
                  translate(v = [13, -75.22, 9.83])
                  {
                    cube(size = [14, 2.4399999999999977, 2.539999999999999], center = false);
                  }
                  translate(v = [13, -72.67999999999999, 9.83])
                  {
                    cube(size = [14, 2.4399999999999977, 2.539999999999999], center = false);
                  }
                  translate(v = [13, -70.14, 9.83])
                  {
                    cube(size = [14, 2.4399999999999977, 2.539999999999999], center = false);
                  }
                }
              }
            }
          }
        }
      }
      translate(v = [0, 0, -50])
      {
        cylinder(h = 62, r = 38.099999999999994, center = false);
      }
    }
    union()
    {
      color(c = "green", alpha = 1)
      {
        translate(v = [-10.5, 7.6, 26.4])
        {
          cube(size = [21, 1, 51.00000000000001], center = false);
        }
      }
      color(c = "black", alpha = 1)
      {
        translate(v = [-10.16, 5.1, 27.4])
        {
          cube(size = [2.539999999999999, 2.5, 49.00000000000001], center = false);
        }
      }
      color(c = "black", alpha = 1)
      {
        translate(v = [7.620000000000001, 5.1, 27.4])
        {
          cube(size = [2.539999999999999, 2.5, 49.00000000000001], center = false);
        }
      }
      color(c = "silver", alpha = 1)
      {
        translate(v = [-4, 8.6, 73.4])
        {
          cube(size = [8, 2.5999999999999996, 5.299999999999997], center = false);
        }
      }
      color(c = "navy", alpha = 1)
      {
        translate(v = [-14, -6.199999999999999, 30.200000000000003])
        {
          cube(size = [28, 1.5999999999999996, 40], center = false);
        }
      }
      color(c = "deepskyblue", alpha = 1)
      {
        translate(v = [-5, -16.2, 62.7])
        {
          cube(size = [10, 10, 7.5], center = false);
        }
      }
      color(c = "black", alpha = 1)
      {
        translate(v = [-8.9, -8.7, 31.700000000000003])
        {
          cube(size = [17.8, 2.5, 2.5], center = false);
        }
      }
    }
  }
}
