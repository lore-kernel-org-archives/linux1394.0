Subject: Re: Troubles with libcam1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1062232609.3f5062213d4db@webmail.cheapnet.it>
References: <1061492166.3f4515c60b09e@webmail.cheapnet.it>
	 <20030822.103529.88471845.yosimoto@limu.is.kyushu-u.ac.jp>
	 <1061547370.3f45ed6a7f8cb@webmail.cheapnet.it>
	 <20030827.185219.78706460.yosimoto@limu.is.kyushu-u.ac.jp>
	 <1062077296.3f4e03704810a@webmail.cheapnet.it>
	 <1062092130.9329.542.camel@dan>
	 <1062146255.3f4f10cf0af24@webmail.cheapnet.it>
	 <1062165627.9329.558.camel@dan>
	 <1062170932.3f4f7134400be@webmail.cheapnet.it>
	 <1062191487.18765.31.camel@dan>
	 <1062232609.3f5062213d4db@webmail.cheapnet.it>
Message-Id: <1062612176.11614.55.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep  3 11:02:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mauri@pop.cheapnet.it
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2003-08-30 at 04:36, mauri@pop.cheapnet.it wrote:
> Dear Dan.
> 
> > Please do try grab_gray_image again. Do not be concerned about the image
> > quality because your camera may be turned off when it starts, then the
> > program turns it on, but it grabs an image before the camera is "warmed
> > up." If you get an image from it, consider it a success.
>  
> I think I will be able to try again the "grab_gray_image" during next week.

It will be good if you can.
I have committed to libdc1394 CVS a new example/grab_color_image that
grabs an image using mode RGB 640x480 and saves it as a PPM called
image.ppm. You do not need to specify any arguments; everything is
automatic. If you need simple changes, let me know.
 
> Another big trouble that I have just discovered is that under Linux (using 
> libcam1394) I've not been able to use RGB mode. My cameras accept RGB mode 
> because under Windows I can do it, but under Linux the best I can have at 
> 640x480 is YUV 4:2:2. The quality difference exists, and unfortunately I can't 
> accept YUV.
> Does anybody know if that is a limit of Linux drivers or the software I've 
> been using?

That is hard to answer since I do not have any experience with libcam.
However, I assure you there is no general problem with using RGB modes
with the Linux1394 drivers. Users of libdc1394 have not reported
problems either. Trust me, if it did not work, we would have heard about
it by now! The new grab_color_image will test it for you.





