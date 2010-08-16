Message-ID: <4C699630.9000608@s5r6.in-berlin.de>
Date: Mon, 16 Aug 2010 21:49:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: fix logging of received PHY packets
References: <4C6909D8.2060904@ladisch.de>
In-Reply-To: <4C6909D8.2060904@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> The packet formats used for sent and received PHY packets are different;
> ensure that the latter are also handled correctly.

Was PHY packet reception actually incorrectly handled?  It seems it...

> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/ohci.c |   12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -415,7 +415,7 @@ static void log_ar_at_event(char dir, in
>  		return;
>  	}
>  
> -	if (header[0] == ~header[1]) {
> +	if (dir == 'T' && header[0] == ~header[1]) {
>  		fw_notify("A%c %s, %s, %08x\n",
>  		    dir, evts[evt], phys[header[0] >> 30 & 0x3], header[0]);
>  		return;
> @@ -435,7 +435,15 @@ static void log_ar_at_event(char dir, in
>  	}
>  
>  	switch (tcode) {
> -	case 0xe: case 0xa:
> +	case 0xe:
> +		if (dir == 'R') {
> +			fw_notify("A%c %s, %s, %08x\n",
> +				  dir, evts[evt], phys[header[1] >> 30 & 0x3],
> +				  header[1]);
> +			break;
> +		}
> +		/* fall through */
> +	case 0xa:
>  		fw_notify("A%c %s, %s\n", dir, evts[evt], tcodes[tcode]);
>  		break;
>  	case 0x0: case 0x1: case 0x4: case 0x5: case 0x9:

...merely missed to log the subtype and payload, which is no great loss.

Before and after the patch the code (i.e. my code) gets it wrong on one
account and is suboptimal on another:

  - quadlet0 == ~quadlet1 is not true for some PHY packets, namely
    VersaPHY packets.

  - While phys[0x0] = "phy config packet" and phys[0x1] = "link-on
    packet" are true to IEEE 1394 table 16-3, they don't tell the
    whole truth:  Extended PHY packets and Loop Test packets also have
    ID 0.  Some VersaPHY packets have ID 1.

We could change the phy packet transmit code path to use
fw_packet.header_length = 12 with the link-internal TCODE << 4 in
header[0] to address the former issue.

Due to the latter issue, I suggest we drop the phys[] array.  More
exhaustive PHY packet reception logging can be handled in userspace
since we probably do not need such logs ad hoc from end users for
trouble-shouting --- unlike e.g. selfID logging and normal AT/AR
logging.  For reference, here is a PHY packet reception logger tool:
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/14303/focus=14309
-- 
Stefan Richter
-=====-==-=- =--- =----
http://arcgraph.de/sr/



