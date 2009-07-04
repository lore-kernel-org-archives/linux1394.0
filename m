Message-ID: <4A4F06BF.8060304@s5r6.in-berlin.de>
Date: Sat, 04 Jul 2009 09:37:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: iso in juju
References: <1224264622.1465.45.camel@dcm.evryx.com>
	<48F8EACC.2060803@joow.be>	 <48FB09B6.2050807@s5r6.in-berlin.de>
	<27dd34e60810241428w3f4cf43aqabe329b6c1809bdc@mail.gmail.com>
In-Reply-To: <27dd34e60810241428w3f4cf43aqabe329b6c1809bdc@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote on 2008-10-24:
> On Sun, Oct 19, 2008 at 3:19 AM, Stefan Richter
> <stefanr@s5r6.in-berlin.de> wrote:
>> BTW, I was wondering if direct firewire-cdev access, alternatively to
>> going through libraw1394, would make sense in libiec61883.  In any case,
>> an IEC 61883 layer with minimal dependencies would certainly be
>> interesting for migrating FFmpeg (libavformat) from dv1394 to juju.

> Even more interesting is a kernel module for IEC 61883 so that DV and
> MPEG-2 can be supplied through V4L2., There are already other devices
> supplying these formats through V4L2, may as well unify the interface.

Besides ffmpeg/libavformat, also pwlib (alias ptlib, a library used by 
teleconferencing applications, e.g. Ekiga) fell by the wayside.  I'm not 
sure if it was mentioned here already; I just became aware of it 
(again?) because Gentoo users noticed a build failure.

There is an AV/C input plugin and an IIDC input plugin in pwlib.  The 
former uses the removed 1st generation raw1394 iso requests (and libavc 
and libdv), and the latter uses libdc1394 v1.  However, pwlib also 
happens to have a V4L2 plugin...
-- 
Stefan Richter
-=====-==--= -=== --=--
http://arcgraph.de/sr/



