Subject: Re: Firewire webcam to v4l output
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <200418174332.551360@pcms>
References: <200418174332.551360@pcms>
Message-Id: <1073664738.28854.55.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan  9 08:13:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Michel Scherhage <techlab@dhd4all.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2004-01-08 at 11:43, Michel Scherhage wrote:
> Dear Development team,
> 
> I'm looking for any that can help me create a video4linux module
> for the firewire webcams.

Are you looking for assistance with coding the module or someone to code
it for you?

> I know there is a way to use the vloopback device to create v4l
> output. However this is to indirect and I am unable to get this
> to work. 

Are you using the CVS version? I highly recommend so. I have made many
changes since the last release that improves it. If you are unable to
make this work, then you would be hard pressed coding a kernel module to
do this. It is too bad kernel 2.6 does not have a stock V4L2 loopback
module.  

> There are also lots of XWindows applications out their.
> However I am using a RedHat based distribution that doesn't have
> any graphical system. I want to be able to use the Apache
> webserver to show the steams with an Java applet.

OK, what is your V4L consumer application?

> I've currently got a similar system up and running, with a simple
> usb webcam on a RedHat 9 based system. Yet I want to be able
> to use the faster I-Bot Firewire webcam.

Understandable.

> I'm thinking about using the libdc1394 API to create a direct link
> to the Video4linux or maybe even the Video4linux2 output.

Heh, this is not possible without vloopback!






