Message-ID: <3FFDD4BF.6050204@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: a userspace ioctl dilemna
References: <1073511349.8161.21.camel@kino.dennedy.org>	 <20040107214213.GA22832@codepoet.org>	 <1073514031.8155.50.camel@kino.dennedy.org>	 <20040107222641.GA23648@codepoet.org>  <3FFC8BF5.3080602@bitplanet.net>	 <1073516686.8157.74.camel@kino.dennedy.org>	 <3FFC9482.9010005@bitplanet.net>	 <1073519739.8157.97.camel@kino.dennedy.org>	 <3FFDCA8C.1040608@bitplanet.net> <1073597470.8157.284.camel@kino.dennedy.org>
In-Reply-To: <1073597470.8157.284.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  8 14:09:04 2004
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: andersen@codepoet.org, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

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



