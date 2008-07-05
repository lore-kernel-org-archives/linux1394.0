From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [libraw1394 patch] Fix raw1394_read_cycle_timer after juju
	integration
Date: Sat, 5 Jul 2008 13:18:41 -0700
References: <tkrat.bef510e320235a97@s5r6.in-berlin.de>
In-Reply-To: <tkrat.bef510e320235a97@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200807051318.41870.dan@dennedy.org>
Sender: Dan Dennedy <ddennedy@gmail.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

On Saturday 21 June 2008, Stefan Richter wrote:
> The ieee1394 version of raw1394_read_cycle_timer() fell over the cliff
> in "First cut at integrating juju".  This brings it back and adds a juju
> version of it.
>
> Also correct a typo in the inline documentation: s/get/read/

Applied now in my universal tree destined for SVN RSN.



