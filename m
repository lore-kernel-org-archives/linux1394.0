Subject: Re: amdtp reception in libiec61883
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040622091748.23a6fb4b.hvilleneuve@cvds.com>
References: <1087174089.30348.24.camel@kino.dennedy.org>
	 <40D22385.9050706@bitplanet.net> <20040618000407.238c190a.hugo@hugovil.com>
	 <1087689279.30351.211.camel@kino.dennedy.org>
	 <20040622091748.23a6fb4b.hvilleneuve@cvds.com>
Message-Id: <1088045316.2433.32.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 23 19:50:07 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hvilleneuve@cvds.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, mknecht@controlnet.com, rah@bash.sh

On Tue, 2004-06-22 at 09:17, Hugo Villeneuve wrote:
> Hi Dan,
> 
> 	I started implementing amdtp reception in libiec61883. I should have
> a working version in a few days. Compared to xmit, we cannot pass as
> arguments to the init function the sampling rate, dimension, format,
> etc, but these informations can be deduced from the CIP header and
> label of isochronous packets. So I'm planning to fill in the amdtp
> structure informations when we receive the first packet only. But
> maybe the application could pass as argument to the init function the
> number of audio channels it wants to receive (which can be lower or
> equal to the actual number of audio channels received), as well as the
> desired format of 16, 24 or 32-bits (which can be different than what
> is actually received in the isochronous packet).
> 
> 	What do you think?

I really have no idea. Essentially, libiec61883 is a fairly minimal
implementation. For example, for DV, I provide a simple optional
interface to group packets by video frame, but we do not do threading to
provide a framestore-like interface. We want to make it fairly easy for
apps, but make it generic and usable enough for nearly any type of
application namely by not imposing certain models or dependencies (like
threading). So, I leave to your capable judgement. You obviously have an
application in this area, so just come up with a sensible layer. Maybe
amdtpplay provides some ideas as well. Maybe you provide simple, but
optional helper functions that change the format/quanitisation. 

Unfortunately, there is not a lot of people working in this space to
provide better feedback. Therefore, I am copying this message to a
couple of folks who are active in Linux pro audio and have worked with
us previously. Maybe they have some 1394 audio equipment and are keen to
collaborate.





