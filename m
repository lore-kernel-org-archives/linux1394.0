From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: OXFW 911 Dual IDE problem
References: <1093042393.7702.8.camel@localhost>
In-Reply-To: <1093042393.7702.8.camel@localhost>
MIME-Version: 1.0
Message-Id: <200408202340.42570.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 20 14:41:10 2004
Content-Type: text/plain;
  charset="windows-1252"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Am Saturday 21 August 2004 00:53 schrieb Patric:
> I have also tried to get the csr_dump tool working, but it seems like
> the function raw1394_new_handle_on_port() has been removed and i'm not
> familiar enough with this project to rewrite the tool.

I had the same problem with csr_dump. I had to update my libraw to v0.10.1 
and create a raw1394 device manually (make dev in the libraw source tree) 
to make it work.

Andreas



