Message-ID: <4B0A5654.2030706@s5r6.in-berlin.de>
Date: Mon, 23 Nov 2009 10:31:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH firewire libraw1394 ffado] make ffado work with the new
	firewire stack
References: <20091119200002.GA15244@redhat.com>
	<4B0A5484.5010809@s5r6.in-berlin.de>
In-Reply-To: <4B0A5484.5010809@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> 		else {
> 			cycle++;
> 			if (cycle > 8000)
> 				cycle -= 8000;
> 		}

			if (cycle >= 8000)
of course.
-- 
Stefan Richter
-=====-==--= =-== =-===
http://arcgraph.de/sr/



