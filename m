From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH 2/2] firewire: fw-ohci: extend logging of bus generations
	and node ID
Date: Sat, 12 Apr 2008 22:18:41 -0400
References: <tkrat.f3c267b896f5d604@s5r6.in-berlin.de>
	<tkrat.af66976aaf531c2f@s5r6.in-berlin.de>
In-Reply-To: <tkrat.af66976aaf531c2f@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200804122218.41123.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-kernel@vger.kernel.org

On Thursday 10 April 2008 06:51:15 pm Stefan Richter wrote:
> Extend the logging of "AR evt_bus_reset, link internal" to "AR
> evt_bus_reset, generation ${selfIDGeneration}".  That way we can check
> whether this generation matches the one seen in self ID complete event
> logging.  See OHCI 1.1 clause 8.4.2.3.
>
> Also extend logging of "firewire_ohci: * selfIDs, generation *" by
> "local node ID ffc*" in self ID logging to make the local node in AT/AR
> event logs more obvious.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---

Good addition for debugging purposes.

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

-- 
Jarod Wilson
jwilson@redhat.com



