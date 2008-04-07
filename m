Date: Mon, 7 Apr 2008 18:50:57 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH update] firewire: fw-ohci: don't append to AT context when
	its not active
In-Reply-To: <200804071228.15292.jwilson@redhat.com>
Message-ID: <tkrat.55037b6099850609@s5r6.in-berlin.de>
References: <200804041705.16864.jwilson@redhat.com>
	<200804062002.58744.jwilson@redhat.com>
	<200804071228.15292.jwilson@redhat.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> On Sunday 06 April 2008 08:02:58 pm Jarod Wilson wrote:
>> +	 * some controllers (like a JMicron JM2380 PCI-e) misbehave and wind
> 
> Note to self: your memory is faulty. Despite the PCI device ID being 2380,
> the chipset is actually JMB381.
> 
> http://www.jmicron.com/Product_JMB38X.htm

I'll change this in the comment.
I will also add the following hunk unless you find a way to stop me.
:-)

@@ -1317,7 +1330,8 @@ static irqreturn_t irq_handler(int irq, 
 	if (!event || !~event)
 		return IRQ_NONE;
 
-	reg_write(ohci, OHCI1394_IntEventClear, event);
+	/* busReset must not be cleared yet, see OHCI 1.1 clause 7.2.3.2 */
+	reg_write(ohci, OHCI1394_IntEventClear, event & ~OHCI1394_busReset);
 	log_irqs(event);
 
 	if (event & OHCI1394_selfIDComplete)

-- 
Stefan Richter
-=====-==--- -=-- --===
http://arcgraph.de/sr/




