Subject: Re: Crash with a JVC gr-d23e dv cam
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <200407181141.46579.yannig.perre@laposte.net>
References: <200407181141.46579.yannig.perre@laposte.net>
Message-Id: <1090391100.1988.40.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 20 23:25:06 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: yannig.perre@laposte.net
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sun, 2004-07-18 at 05:41, Sandra et Yannig wrote:
> Hi,
>  
> Recently, I bought a GR-D23E (JVC). So I decide to plug it on my Linux box (a 
[...]
> But when I try to use kino in order to grab something, kino prints a single 
> frame and then ... nothing more. If i try to kill kino, my system freeze but 
> if i unplug the camera, kino crash (but not my system) and i cannot access 
> the dvcam anymore.

What version is libdv?

Some things to try:

Does it work if you do not enable AV/C ?
Does dvgrab work to capture? There is a --noavc option to dvgrab as
well.
Without AV/C you need to press play manually.






