Message-ID: <1062617481.3f564189cf479@webmail.cheapnet.it>
From: mauri@pop.cheapnet.it
Subject: Re: Troubles with libcam1394
References: <1061492166.3f4515c60b09e@webmail.cheapnet.it>  <20030822.103529.88471845.yosimoto@limu.is.kyushu-u.ac.jp>  <1061547370.3f45ed6a7f8cb@webmail.cheapnet.it>  <20030827.185219.78706460.yosimoto@limu.is.kyushu-u.ac.jp>  <1062077296.3f4e03704810a@webmail.cheapnet.it>  <1062092130.9329.542.camel@dan>  <1062146255.3f4f10cf0af24@webmail.cheapnet.it>  <1062165627.9329.558.camel@dan>  <1062170932.3f4f7134400be@webmail.cheapnet.it>  <1062191487.18765.31.camel@dan>  <1062232609.3f5062213d4db@webmail.cheapnet.it> <1062612176.11614.55.camel@dan>
In-Reply-To: <1062612176.11614.55.camel@dan>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep  3 12:33:02 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

> It will be good if you can.
> I have committed to libdc1394 CVS a new example/grab_color_image that
> grabs an image using mode RGB 640x480 and saves it as a PPM called
> image.ppm. You do not need to specify any arguments; everything is
> automatic. If you need simple changes, let me know.
>  

Very well.

Unfortunately I haven't been able to install a new linux box: maybe during 
next week-end.

My most important need is to be able to capture from multiple cameras.
The scenario is: 9 or 10 cameras connected to a PC. The PC polls from each one 
in a "round robin" manner. I need 1, or maybe 2, frames per second from each 
camera.
Other great feature could be the opportunity to choose the format and mode for 
each shot, even if my very first need is 640x480 24bit RGB.
I thought it could help to have the program ask for some parameters:
a. camera id
b. output file name and/or path
c. format and mode of shot

I understand that all I'm asking could be too much, but it would solve my 
current problems at 100%.
 
> That is hard to answer since I do not have any experience with libcam.
> However, I assure you there is no general problem with using RGB modes
> with the Linux1394 drivers. Users of libdc1394 have not reported
> problems either. Trust me, if it did not work, we would have heard about
> it by now! The new grab_color_image will test it for you.
>

This assures me a bit more.
It would be interesting for me to know more about the most used cameras from 
people of this list.
I'm testing the software solutions with unibrain fire-i and probably will use 
fire-i400 in my project. What do other people use?

Thank you in advance,
Best Regards
Alex



