
# ganttcal: a calendar for ganttproject


[**Ganttproject**](https://ganttproject.biz)
is project management software written in Java.
Its primary view is a Gantt chart.
This **ganttcal** perl script serves up the task information as a calendar view.

![Sample calendar month view, showing tasks span days](image1.png)


## Background

I'm digging up an ancient perl script here, written around 2006,
but I've always intended to contribute it since **ganttproject** doesn't have a calendar view.
IMHO, even Microsoft Project's calendar view isn't as useful as this puppy.

But, as this thing is a Perl CGI script,
it's designed for the old LAMP or WAMP stack—_P_ for _Perl_ instead of _PHP_. 😉
And Ganttproject is a Java application. Lots of dependencies not common on modern systems.

In the old days, we'd store our ganttproject `.gan` files on a LAN drive that the project manager
would update from her local machine. (Most of our apps ran on Java back then, so small dependency.)
Our server with the WAMP stack would serve this perl calendar script as a web page that would read from
the udpated Ganttproject file.


## Set up

Here in this repo, to somewhat hide the dependency stack, you can run this **ganttcal** perl script from a
container with Apache HTTP Server.

[Install Docker](https://docs.docker.com/engine/install/) and from this repository folder, run:

    docker compose up --build -d

On Linux you'll need to add your local user to the `docker` group to run the command without `sudo`.

    /bin/bash -c "sudo usermod -aG docker $USER"

That's it.

Of course you'll still need to [install Ganttproject](https://www.ganttproject.biz/download/free)
to edit `.gan` files, such as the `data/DocOrg.gan` file.

**Tip:** Ganttproject requires Java with OpenJFX and the maintainer has tested it on version 17.
I've personally tested it on Arch Linux with:

- [Liberica JDK 17 with OpenJFX](https://bell-sw.com/pages/downloads/?version=java-17&vtabs=true)
- [Zulu JDK 17 with OpenJFX](https://www.azul.com/downloads/?version=java-17-lts&package=jdk-fx#zulu)


## Configure

Put your Ganttproject files in the `data` folder.

In the `cgi-bin/ganttcalsetup.pl` file, if you change the `$defaultproj`
variable to the base name of your own ganttproject file, it will come up
as the default for:

    http://localhost:8002/cgi-bin/ganttcal

The following other configuration variables are available,
provided as query parameters in the URL.

- _file_ - name of the ganttproject file. The default is ganttcal
- _year_ - the year to start on. The default is the current year.
- _start_ - the month to start on. The default is the current month.
- _months_ - the number of months to display (including the starting month). The default is 3.

For example:

    http://localhost:8002/cgi-bin/ganttcal?file=Team&year=2025&start=7&months=6

Other than the file name, you can select values for the other parameters
in the interface once displayed.


## Ganttproject requirements

- All tasks are assumed to have two parent tasks, and the name of the parent tasks are
  used as a prefix to the task in the calendar output. Therefore, top-level tasks in
  your ganttproject that have only 1 or 0 children do not show up on the calendar.
  One way to handle those one-off tasks is to put them into a "Misc" top-level task.

- For events to display nicely, they need to be relatively short. If you have a task
  that is more than about 20 characters, give it a short title followed by a comma 
  and the rest of the description. for example:
  
  **Change:** Do a thorough review of the bluelines and copyedit if necessary  
  **To:** Review bluelines, be thorough and copyedit if necessary

  It will display in the calendar cell as: `[> Review bluelines >`
  with the text after the comma as hover help. Cells with hover help display text in
  blue.
 
- Weekends are taken into account when calculating durations, but holidays are not.
  An end date that follows a holiday might not align with your ganttproject end date.
