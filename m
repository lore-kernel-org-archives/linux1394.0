Date: Sat, 20 Nov 2010 20:20:44 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: check for 1394a compliant IRM, fix
	inaccessibility of Sony camcorder
Message-ID: <20101120202044.283f1212@stein>
In-Reply-To: <tkrat.740b506673ccbf6d@s5r6.in-berlin.de>
References: <AANLkTimIFRbKWYjFd56acxT2A6nnH6l3-7Q_UyORnonW@mail.gmail.com>
	<4C017477.8000008@s5r6.in-berlin.de>
	<4C0284E7.3050803@s5r6.in-berlin.de>
	<tkrat.740b506673ccbf6d@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On May 30 Stefan Richter wrote:
> Per IEEE 1394 clause 8.4.2.3, a contender for the IRM role shall check
> whether the current IRM complies to 1394a-2000 or later.  If not force a
> compliant node (e.g. itself) to become IRM.  This was implemented in the
> older ieee1394 driver but not yet in firewire-core.
> 
> An older Sony camcorder (Sony DCR-TRV25) which implements 1394-1995 IRM
> but neither 1394a-2000 IRM nor BM was now found to cause an
> interoperability bug:
>   - Camcorder becomes root node when plugged in, hence gets IRM role.
>   - firewire-core successfully contends for BM role, proceeds to perform
>     gap count optimization and resets the bus.
>   - Sony camcorder ignores presence of a BM (against the spec, this is
>     a firmware bug), performs its idea of gap count optimization and
>     resets the bus.
>   - Preceding two steps are repeated endlessly, bus never settles,
>     regular I/O is practically impossible.
> http://thread.gmane.org/gmane.linux.kernel.firewire.user/3913
> 
> This is an interoperability regression from the old to the new drivers.
> Fix it indirectly by adding the 1394a IRM check.  The spec suggests
> three and a half methods to determine 1394a compliance of a remote IRM;
> we choose the method of testing the Config_ROM.Bus_Info.generation
> field.  This is data that firewire-core should have readily available at
> this point, i.e. does not require extra I/O.
> 
> Reported-by: Clemens Ladisch <clemens@ladisch.de> (missing 1394a check)
> Reported-by: H. S. (issue with Sony DCR-TRV25)
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

While this dealt with braindead Sony camcorder firmware, it apparently
regressed with braindead Canon MV5i camcorder firmware.

https://bugzilla.redhat.com/show_bug.cgi?id=633260

The reporter said that applications don't recognize a device anymore
and provided a kernel log with firewire-ohci debug option on.

This is the bus info block of the camcorder:
404  31333934  bus_name "1394"
408  e0648100  irmc 1, cmc 1, isc 1, bmc 0, cyc_clk_acc 100, max_rec 8 (512)
40c  00008500  company_id 000085     | CANON INC.
410  005eb597  device_id 00005eb597  | EUI-64 00008500005eb597

This are the software-triggered bus resets as seen in the reporter's
log:
  1. Roles: Linux = BM, Canon = root and IRM
     Linux sets gap count = 5 and root-holdoff bit on camcorder,
     resets the bus
  2. Linux realizes that the camcorder isn't a 1394a IRM,
     sets gap count = 5 and own root-holdoff bit, resets bus
     Roles: Linux = root and IRM and BM
  3. Canon resets the bus, no changes of node IDs and roles, but
     gap count falls back to 63
  4. Linux sets gap count = 5 and own root-holdoff bit, resets bus,
     no changes of node IDs and roles
  5. Canon resets bus, now it becomes root by this and gap count
     falls back to 63
     Roles: Linux = BM, Canon = root and IRM
  6. see step 2

There the log stops but I guess this game repeats then.

Looks like we need to track bus reset history somehow to prevent bus
reset loops due to braindead firmwares.  E.g.:
  - count "IRM is not 1394a compliant, making local node... root"
    events,
  - if the number of nodes with active link changes, reset that count
    to zero,
  - if the count reaches a threshold (e.g. three or four), do not
    attempt to wrestle the IRM role from the rogue node

I need to think more about it.  There is also the issue of gap count
which a broken IRM might mess with.
-- 
Stefan Richter
-=====-==-=- =-== =-=--
http://arcgraph.de/sr/



