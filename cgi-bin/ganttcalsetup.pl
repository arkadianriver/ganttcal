
# Set to the directory on your server where the .gan file lives
$sharepath = '/var/www/data/';

# Set to the basename of the default .gan file that you want to show
# up when the url simply calls /cgi-bin/ganttcal
# If you use multiple gantt files and want to point to another one,
# pass the name of that file as an input parameter in your URL. For
# example, to view a gantt file called myothergantt.gan, the URL would
# be something like:
#   http://myserver.example.com/cgi-bin/ganttcal?file=myothergantt
$defaultproj = 'DocOrg';

# GanttProject allows you to export your gantt chart as HTML. If you
# want your users to be able to see these, export the gantt chart
# periodically and save it to the location where the following web path
# points. For example, if you export your gantt chart to a path like
# C:/wamp/www/gantt/mygantt.html and your default web server
# path is configured for C:/wamp/www, then your path would be something
# like this:
# $webpath = 'http://myserver.example.com/gantt/';
$webpath = 'http://localhost:8002/';
