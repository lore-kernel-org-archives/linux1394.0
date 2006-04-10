Subject: Re: [RFC: 2.6 patch] the overdue removal of
	RAW1394_REQ_ISO_{LISTEN,SEND}
From: Andy Wingo <wingo@pobox.com>
In-Reply-To: <200604081218.24544.dan@dennedy.org>
References: <20060406224706.GD7118@stusta.de>
	 <44374FC0.3070507@s5r6.in-berlin.de>  <200604081218.24544.dan@dennedy.org>
Message-Id: <1144669360.6051.46.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 10 04:51:05 2006
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org

Hi,

On Sat, 2006-04-08 at 12:18 -0700, Dan Dennedy wrote:
> Unfortunately, gstreamer still uses legacy raw1394 iso interface

The last time I looked at using the new raw1394 interface, libraw1394 in
debian wasn't new enough. In my current dapper installation, the version
is 0.10.1 -- the same as in debian unstable. This was uploaded last in
November 2004.

Here are some bugs regarding the new version:
https://launchpad.net/distros/ubuntu/+source/libraw1394/+bugs

The ubuntu package maintainer is the same as the debian maintainer.

Do what you want -- in GStreamer I can add conditional code so that it
works against either version of the raw1394 interface, once I get a
system with the newer libraw1394. We've had enough advance notice.

Regards,
-- 
Andy Wingo
http://wingolog.org/




