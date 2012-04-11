Date: Wed, 11 Apr 2012 22:16:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 6/6] firewire: core: fw_device_refresh(): clean up error
	handling
Message-ID: <20120411221641.1262208e@stein>
In-Reply-To: <4F85A5CF.2040606@ladisch.de>
References: <4F85A4CB.5050204@ladisch.de>
	<4F85A5CF.2040606@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sf.net

On Apr 11 Clemens Ladisch wrote:
> In fw_device_init() and fw_device_refresh(), if a call to
> read_cofig_rom() fails, the operation is retried a few times, with
> these retries being controlled by the MAX_RETRIES and RETRY_DELAY
> symbols.
> 
> fw_device_refresh() also reads part of the config rom by calling
> reread_config_rom().  Any errors from this call resulted in retries
> with MAX_RETRIES/2 and RETRY_DELAY/2.
> 
> There is no reason to require that a device that has initiated a bus
> reset must react faster to read requests than a device that has just
> been plugged in.  Furthermore, if the config rom has changed, any
> errors from the following read_config_rom() call are then handled
> with the normal retry count and delay.
> 
> Remove this inconsistency by always using the normal retry count and
> delay.  (This also makes the two error handlers identical and allows
> merging them.)

Faster and fewer retries were based on the heuristics that a state
change from "successfully probed device" to "device needs re-probe, but now
gives us errors" likely means "the device has been switched off".  I have
got a device here whose PHY continues to work as repeater on bus power but
forgets to unset its selfID.L bit if self-power is switched off.
Power-down of this device is observed as bus reset followed by consistent
transaction failures by missing ack.

After your change it takes the kernel longer to decide that the device is
gone for good.  Since this is usually tolerable and since your change
simplifies the code, I agree to it.

Will commit the whole series soon if there are no complaints from anybody
else.
-- 
Stefan Richter
-=====-===-- -=-- -=-==
http://arcgraph.de/sr/

