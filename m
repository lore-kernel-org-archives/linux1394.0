Message-ID: <1062232609.3f5062213d4db@webmail.cheapnet.it>
From: mauri@pop.cheapnet.it
Subject: Re: Troubles with libcam1394
References: <1061492166.3f4515c60b09e@webmail.cheapnet.it>  <20030822.103529.88471845.yosimoto@limu.is.kyushu-u.ac.jp>  <1061547370.3f45ed6a7f8cb@webmail.cheapnet.it>  <20030827.185219.78706460.yosimoto@limu.is.kyushu-u.ac.jp>  <1062077296.3f4e03704810a@webmail.cheapnet.it>  <1062092130.9329.542.camel@dan>  <1062146255.3f4f10cf0af24@webmail.cheapnet.it>  <1062165627.9329.558.camel@dan>  <1062170932.3f4f7134400be@webmail.cheapnet.it> <1062191487.18765.31.camel@dan>
In-Reply-To: <1062191487.18765.31.camel@dan>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug 30 01:38:03 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Dear Dan.

> Please do try grab_gray_image again. Do not be concerned about the image
> quality because your camera may be turned off when it starts, then the
> program turns it on, but it grabs an image before the camera is "warmed
> up." If you get an image from it, consider it a success.
 
I think I will be able to try again the "grab_gray_image" during next week.
 
> heh, well you read my previous answer to this. I have JPEG saving code
> handy, and I am willing to couple it with a modified version of the
> grab_gray_image for color for you. Also, I will make it such that it
> does not turn off the camera or its transmission so you do not have
> warmup problems.

Thank you for your help. I would need a software that saves without quality 
loss (no jpeg then). PPM or RAW could be fine.

Another big trouble that I have just discovered is that under Linux (using 
libcam1394) I've not been able to use RGB mode. My cameras accept RGB mode 
because under Windows I can do it, but under Linux the best I can have at 
640x480 is YUV 4:2:2. The quality difference exists, and unfortunately I can't 
accept YUV.
Does anybody know if that is a limit of Linux drivers or the software I've 
been using?

Thanks to all.
Alex



