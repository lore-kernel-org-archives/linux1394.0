Subject: Re: Troubles with libcam1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1062170932.3f4f7134400be@webmail.cheapnet.it>
References: <1061492166.3f4515c60b09e@webmail.cheapnet.it>
	 <20030822.103529.88471845.yosimoto@limu.is.kyushu-u.ac.jp>
	 <1061547370.3f45ed6a7f8cb@webmail.cheapnet.it>
	 <20030827.185219.78706460.yosimoto@limu.is.kyushu-u.ac.jp>
	 <1062077296.3f4e03704810a@webmail.cheapnet.it>
	 <1062092130.9329.542.camel@dan>
	 <1062146255.3f4f10cf0af24@webmail.cheapnet.it>
	 <1062165627.9329.558.camel@dan>
	 <1062170932.3f4f7134400be@webmail.cheapnet.it>
Message-Id: <1062191487.18765.31.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 29 14:10:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mauri@pop.cheapnet.it
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2003-08-29 at 11:28, mauri@pop.cheapnet.it wrote:
> Ok, I was a bit confused.
> 
> I will try Coriander as soon as possible, even if I already know that it can't 
> help me to reach my goal.
> 
> I tried to test once grab_gray_image.c, but with no success. I'm not sure 
> about the installation of the whole linux box and so I will repeat it ASAP.

Please do try grab_gray_image again. Do not be concerned about the image
quality because your camera may be turned off when it starts, then the
program turns it on, but it grabs an image before the camera is "warmed
up." If you get an image from it, consider it a success.

> Where can I find the procedure for installing and get "Coriander"
> and/or grab_gray_image.c working by starting from a fresh linux box?
> 
> Does anybody know where I could find the program I need?

heh, well you read my previous answer to this. I have JPEG saving code
handy, and I am willing to couple it with a modified version of the
grab_gray_image for color for you. Also, I will make it such that it
does not turn off the camera or its transmission so you do not have
warmup problems.






