From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH update] firewire: fw-ohci: don't append to AT context when
	its not active
Date: Mon, 7 Apr 2008 12:28:15 -0400
References: <200804041705.16864.jwilson@redhat.com>
	<200804062002.58744.jwilson@redhat.com>
In-Reply-To: <200804062002.58744.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200804071228.15292.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sunday 06 April 2008 08:02:58 pm Jarod Wilson wrote:
> +	 * some controllers (like a JMicron JM2380 PCI-e) misbehave and wind

Note to self: your memory is faulty. Despite the PCI device ID being 2380, the chipset is actually JMB381.

http://www.jmicron.com/Product_JMB38X.htm


-- 
Jarod Wilson
jwilson@redhat.com



