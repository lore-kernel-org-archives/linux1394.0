From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: unnecessary BM delay after generation rollover
Date: Mon, 24 Mar 2008 16:11:35 -0400
References: <tkrat.7cb6088b953ca5bd@s5r6.in-berlin.de>
In-Reply-To: <tkrat.7cb6088b953ca5bd@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803241611.35825.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-kernel@vger.kernel.org

On Monday 24 March 2008 03:56:40 pm Stefan Richter wrote:
> Noticed by Jarod Wilson:  The bus manager work was unnecessarily delayed
> each time the bus generation counter rolled over.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Much nicer than the crappy patch I had in mind (just adding another && 
0xff). :)

Signed-off-by: Jarod Wilson <jwilson@redhat.com>


-- 
Jarod Wilson
jwilson@redhat.com



