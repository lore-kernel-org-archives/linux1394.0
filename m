From: Michael Born <michael.born@stud.uni-hannover.de>
Subject: Re: External trigger ...
References: <3E3973A8.1010806@dia.fi.upm.es>
In-Reply-To: <3E3973A8.1010806@dia.fi.upm.es>
MIME-Version: 1.0
Message-Id: <200301311110.55486.michael.born@stud.uni-hannover.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 31 02:12:01 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Hi.

> We have here a Sony VL500 and Sony V500 cameras. We are thinking
> in doing stereo vision and we like to have perfect stereo pairs by
> capturing two images at the same time. To do this we need to use the
> external trigger capability of these cameras and then ...
>
> - Is there some hardware (cables included) sold anyware to generate the
> trigger
> signal?
> - Has anybody do such a thing? If so, do you have some manual to do that?

All you need is an electric pulse ... normally synchronized with the object 
you want to inspect.
This trigger signal is nothing special, just a 3-5V signal.

If there is no need to synchronize then just use a function generator with 
square pulses and choose a correct frequency.

Regards
Michael



