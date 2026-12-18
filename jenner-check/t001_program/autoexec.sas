/* cap input rows for the captured run */
options obs=100;
/* stand-in for the author's roansa library: a library holding one small table */
libname roansa "%sysfunc(pathname(work))";
data roansa.data_all;
	input Unique_ID Maintenance_flag record_id Vehicle_speed_sensor Engine_RPM fleetid :$13. truckid :$13.;
	datalines;
103 0 8001 43 1047 Fleet_00713F1 Truck_0711X1
203 1 2474 77 1213.5 Fleet_00313F1 Truck_0751X1
;
run;
