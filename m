Message-ID: <1061492166.3f4515c60b09e@webmail.cheapnet.it>
From: mauri@pop.cheapnet.it
Subject: Re: Troubles with libcam1394
References: <1061472711.3f44c9c790861@webmail.cheapnet.it> <1061485092.663.7.camel@dan>
In-Reply-To: <1061485092.663.7.camel@dan>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 22 01:14:15 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, YOSHIMOTO@1control.com, Hiromasa <yosimoto@limu.is.kyushu-u.ac.jp>

Hi.

I tried to contact the author of libcam1394 some weeks ago, but got no answer.

I'm not a C programmer, so I'm not sure about how to modify the source.
I've been in trouble with grab_gray_image 'cause it stalls after printing the 
camera features.

Do you know how to solve this problem?

Thank you.
Alex


Scrive Dan Dennedy <dan@dennedy.org>:

> On Thu, 2003-08-21 at 09:31, mauri@pop.cheapnet.it wrote:
> > Hi everybody.
> > 
> > Hope this is the right list to write to.
> > 
> > I have bought a webcam from Unibrain called Fire-I.
> > This cheap camera should be compatible with IIDC v1.04.
> > 
> > I have tried to use cam1394 (see libcam1394-0.1.6.tar.gz that you can find
> at 
> > ftp://ftp.unibrain.com/pub/linux1394/).
> > Using the -D let you have the window with real time video, and it works.
> > All I need is to use the -O for saving to disk a snapshot, but I can't get
> it 
> > work. From the command line you get no error message, but no file gets
> created 
> > everywhere I've been looking.
> > 
> > Does anybody know how to use at best that software?
> 
> I have never heard of libcam1394. I downloaded it from unibrain and
> checked it out. I see it is using a custom Linux1394 module, which can
> be obtained from the author's site. I doubt you will get much help here
> because his tools are not popular. I suggest you contact the author
> directly, and I have cc'ed him on this reply.
> 
> > Or does anybody know a simple and stable software to be used from the
> command 
> > line for grabbing 640x480 color images from a firewire webcam like Unibrain
> 
> > Fire-I?
> 
> You can change the grab_gray_image example from libdc1394 to use a color
> image format. You can also hack the dc1394_vloopback example to work
> with a video4linux application that provides what you need, like perhaps
> motion.
> 
> 
> 





