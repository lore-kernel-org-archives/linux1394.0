Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <1219726887.9741.32.camel@pisces.mit.edu>
References: <1219726887.9741.32.camel@pisces.mit.edu>
Date: Mon, 25 Aug 2008 22:10:49 -0700
Message-Id: <1219727449.9741.42.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Some additional notes on this patch series I just sent:

- Each patch is runnable without the patches that follow it so you can
do incremental testing if you wish.

- I have successfully tested these patches using IIDC cameras and both
packet-per-buffer and dual-buffer mode on my TI controller.  However,
considering the large extent of the change, I would really appreciate
testing on other controllers and other applications, such as dvgrab,
avc, or audio applications which I have not tested.

- Note that I have not modified the user-space API in any way, so this
change does not require a version bump.  However, I will soon send a
patch that does modify the user-space API by allowing a user to
explicitly request packet-per-buffer mode (without packet
consolidation).

Please feel free to send me your comments or questions.

Regards,
David




