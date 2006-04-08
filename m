From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [RFC: 2.6 patch] the overdue removal of RAW1394_REQ_ISO_{LISTEN,SEND}
References: <20060406224706.GD7118@stusta.de> <200604081218.24544.dan@dennedy.org> <443813C4.9090000@s5r6.in-berlin.de>
In-Reply-To: <443813C4.9090000@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200604081825.53461.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  8 18:32:01 2006
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Adrian Bunk <bunk@stusta.de>, scjody@modernduck.com, linux-kernel@vger.kernel.org

On Saturday 08 April 2006 12:49, Stefan Richter wrote:
> Dan Dennedy wrote:
> > can nag someone at Fluendo. I think another high profile app that might
> > be affected is GnomeMeeting/Ekiga, but I have not kept close track of it.
> >
> It appears from grep'ing through the sources of Ekiga 2.0.1 that it does
> not access (lib)raw1394 by itself.

I just checked, and it is actually in the openh323 pwlib's vidinput_avc 
module.



