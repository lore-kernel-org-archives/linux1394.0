From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: fw-ohci: log regAccessFail events
Date: Thu, 3 Apr 2008 20:35:45 -0400
References: <200804031718.24058.jwilson@redhat.com>
	<47F55074.6060103@s5r6.in-berlin.de>
In-Reply-To: <47F55074.6060103@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200804032035.45586.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thursday 03 April 2008 05:47:32 pm Stefan Richter wrote:
> Jarod Wilson wrote:
> > logging them would be good, so we can see if they
> > are a real problem we should be taking into account anywhere in the code.
> 
> Committed to linux1394-2.2.git with the following change:

Okay, but I was thinking maybe we'd want it in linux1394-2.6.git... ;)

-- 
Jarod Wilson
jwilson@redhat.com



