From: Dan Dennedy <dan@dennedy.org>
Subject: Re: libiec61883 fixes
Date: Mon, 14 May 2007 22:02:11 -0700
References: <463E39C4.4080307@users.sourceforge.net>
In-Reply-To: <463E39C4.4080307@users.sourceforge.net>
MIME-Version: 1.0
Message-Id: <200705142202.11774.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <mweihs@users.sourceforge.net>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Sunday 06 May 2007 13:25, Manfred Weihs wrote:
> I played a bit around with libiec61883 trying to use the tool test-amdtp
> to play audio on my Sony LISSA HiFi set.
> 
> I made the following changes (see the attached patch):
> 
> 1) I made IEC 60958 conformant PCM data more standard compliant. In
> particular, I correctly calculate parity and PAC code. This was the
> major fix that was necessary to make the Sony LISSA HiFi set output my
> streams.
> 
> 2) I fixed the buffer variable in the fill_packet function to unsigned
> char. The problem with (signed) char was that the compiler treats values
> greater than 127 as negative and when it implicitly converts them to
> (long) integers for the bit shifting operations, it sets all the more
> significant bits (e. g. 0xa3 is converted to 0xffffffa3), which
> obviously creates mess (i. e. noise in the speakers).
> 
> 3) In case packets get dropped (e. g. due to high load), the algorithm
> for generating SYT timestamps gets out of sync with the actual cycle
> count. I introduced a new function iec61883_cip_resync that (similar to
> iec61883_cip_init) resets some internal variables and synchronises the
> SYT timestamp generation with the cycle count. This function is called
> when dropped packets are detected. Unfortunately this turned out not to
> be sufficient because after dropped packets the reported cycle count is
> not correct. Therefore, I check whether the timestamps are in sync and
> resynchronise if necessary.
> 
> 4) I fixed some compiler warnings (mostly signedness issues) and removed
> an unused field of a struct.

I applied these parts of the patch.
 
> I propose that you integrate this patch into libiec61883. It makes
> libiec61883 work with my hardware. You might consider changing the data
> format in the example from IEC61883_AMDTP_FORMAT_RAW to
> IEC61883_AMDTP_FORMAT_IEC958_PCM (as indicated by a comment). This is
> the format required for my HiFi set, and perhaps it is generally the
> more usual format.

After discussion with Hugo, I decided not to apply this part.



