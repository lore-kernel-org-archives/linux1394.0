From: Arne Caspari <arnem@Informatik.Uni-Bremen.DE>
Subject: Re: External trigger ...
Message-ID: <20030131093651.GA17681@localhost>
Reply-To: linux1394-devel@lists.sourceforge.net
References: <3E3973A8.1010806@dia.fi.upm.es>
Mime-Version: 1.0
In-Reply-To: <3E3973A8.1010806@dia.fi.upm.es>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 31 01:38:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Reply to the mail from Jose Miguel Buenaposada (jmbuena@dia.fi.upm.es):

> Hi,
> 
> - Has anybody do such a thing? If so, do you have some manual to do that?

Triggering should be rather simple: If you fire the trigger, the camera 
sends one image to the host. 

One thing you have to take into account is that the Sony V500 ( and VL500 ) 
can not be triggered to more than 15 FPS ( according to the specs ). In 
reality, I only managed to trigger the VL500 only up to 10FPS. 

Best regards, 

Arne Caspari


> 
> Thanks a lot in advance for your help (and for this great support for 
> ieee 1394
> on Linux kernel ;-)).
> 
> Regards
> Jos? Miguel.
> 
> -- 
> -------------------------------------------------------------------
> Jose Miguel Buenaposada Biencinto
> Facultad de Inform?tica                  | Computer Science School
> Universidad Polit?cnica de Madrid  (UPM) | Madrid Tech. University.
> Campus de Montegancedo s/n 
> 28660 Boadilla del Monte, Madrid (ESPA?A)| (SPAIN)
> Voice:    +34 91 336 69 47
> Fax  :    +34 91 352 48 19
> jmbuena@dia.fi.upm.es
> http://www.dia.fi.upm.es/~jmbuena,
> http://www.dia.fi.upm.es/~lbaumela/FaceExpressionRecognition
> -------------------------------------------------------------------
> Yo soy Precario FPU, ? y tu ?: http://www.precarios.org
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.NET email is sponsored by:
> SourceForge Enterprise Edition + IBM + LinuxWorld = Something 2 See!
> http://www.vasoftware.com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



