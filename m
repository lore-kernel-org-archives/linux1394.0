From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: a userspace ioctl dilemna
Message-ID: <009601c3d668$d97433c0$ebfea8c0@Quassia>
MIME-Version: 1.0
In-Reply-To: <3FFDD4BF.6050204@bitplanet.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  8 20:28:02 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Linux1394-Devel' <linux1394-devel@lists.sourceforge.net>

I hope video1394 won't be replaced, since a lot of folks depend on it.  It
could be that the new raw1394 interface can replace it, but please let folks
try to migrate their applications first.  When I last tried raw1394 some six
months back, it definitely wasn't a replacement.

Cheers --Kurt

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of Kristian
H=F8gsberg
Sent: Thursday, January 08, 2004 2:08 PM
To: Dan Dennedy
Cc: andersen@codepoet.org; Linux1394-Devel
Subject: Re: a userspace ioctl dilemna

Dan Dennedy wrote:
> On Thu, 2004-01-08 at 16:24, Kristian H=F8gsberg wrote:

...

>> No trouble, it took me 10 minutes to write that patch.  I see from=20
>> your other mail that you got it working anyway, but I think we=20
>> should apply the patch even so, as it uses the _IOW define=20
>> correctly.  Would it be a problem for you if the ioctl number=20
>> changes from 2.6.0 to 2.6.1?
>
> Yes, my problem is more a change management one. I may just deprecate
> usage of video1394 for DV transmission throughout my apps and simply
> say for kernel 2.6.0+ you must use dv1394 or the new raw1394_iso api
> once its interface has settled--I think it is for transmission, but
> maybe only very recently for reception. I would say, in perhaps a
> year, I am comfortable with using raw1394_iso exclusively for all new
> versions of my apps.

Sounds good, I think we should have phased out video1394 long ago.  What=20
do you think the timeframe is for removing video1394 and dv1394
entirely from the kernel in favour of the raw1394_iso api? amdtp could
probably be removed today, I don't think there are any users :-)

Kristian


-------------------------------------------------------
This SF.net email is sponsored by: Perforce Software.
Perforce is the Fast Software Configuration Management System offering
advanced branching capabilities and atomic changes on 50+ platforms.
Free Eval! http://www.perforce.com/perforce/loadprog.html
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




