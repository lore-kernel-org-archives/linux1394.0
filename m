Message-ID: <1062170932.3f4f7134400be@webmail.cheapnet.it>
From: mauri@pop.cheapnet.it
Subject: Re: Troubles with libcam1394
References: <1061492166.3f4515c60b09e@webmail.cheapnet.it>  <20030822.103529.88471845.yosimoto@limu.is.kyushu-u.ac.jp>  <1061547370.3f45ed6a7f8cb@webmail.cheapnet.it>  <20030827.185219.78706460.yosimoto@limu.is.kyushu-u.ac.jp>  <1062077296.3f4e03704810a@webmail.cheapnet.it>  <1062092130.9329.542.camel@dan>  <1062146255.3f4f10cf0af24@webmail.cheapnet.it> <1062165627.9329.558.camel@dan>
In-Reply-To: <1062165627.9329.558.camel@dan>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 29 08:30:06 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Ok, I was a bit confused.

I will try Coriander as soon as possible, even if I already know that it can't 
help me to reach my goal.

I simply need a command line program to grab a single frame from multiple 
camera (one at a time) and save it into a 24bit color file.

I tried to test once grab_gray_image.c, but with no success. I'm not sure 
about the installation of the whole linux box and so I will repeat it ASAP.

Where can I find the procedure for installing and get "Coriander"
and/or grab_gray_image.c working by starting from a fresh linux box?

Does anybody know where I could find the program I need?

Thanks in advance.
Alex


Scrive Dan Dennedy <dan@dennedy.org>:

> libdc1394 and libcam1394 are separate libraries that virtually implement
> the same thing. You indicated a problem when using libcam1394, and are
> not sure where the problem lies, in the library or drivers. My
> suggestion is to do a very simple experiment by trying an application
> that uses libdc1394 instead of libcam1394. libdc1394 comes with example
> applications, and there is also the GTK+ Coriander application that uses
> libdc1394.
> 
> On Fri, 2003-08-29 at 04:37, mauri@pop.cheapnet.it wrote:
> > Sorry Dan,
> > but I can't understand.
> > 
> > Unfortunately I am not a C programmer.
> > I thought "libdc1394" was just the library colletion and not an
> application.
> > How could I test my cameras directly with libdc1394?
> > 
> > 
> > Scrive Dan Dennedy <dan@dennedy.org>:
> > 
> > > On Thu, 2003-08-28 at 09:28, mauri@pop.cheapnet.it wrote:
> > > > Unibrain said that the problem is not on the camera itself. I can
> confirm
> > > 
> > > > it 'cause under windows it works fine: you can "power on" and "power
> off"
> > > the 
> > > > camera through their Microsoft Windows software called Fire-I.
> > > > 
> > > > Can it be a bug of the libdc1934 or the ieee1394 driver?
> > > 
> > > I don't know because you tested it with the libcam1394 application and
> > > not a libdc1394. Does it happen with libdc1394?
> > > 
> > > 
> > > 
> > 
> > 
> 
> 
> 
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 





