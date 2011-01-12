Date: Wed, 12 Jan 2011 15:19:21 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: check for 1394a compliant IRM, fix
	inaccessibility of Sony camcorder
Message-ID: <20110112151921.0a363daa@stein>
In-Reply-To: <20101120202044.283f1212@stein>
References: <AANLkTimIFRbKWYjFd56acxT2A6nnH6l3-7Q_UyORnonW@mail.gmail.com>
	<4C017477.8000008@s5r6.in-berlin.de>
	<4C0284E7.3050803@s5r6.in-berlin.de>
	<tkrat.740b506673ccbf6d@s5r6.in-berlin.de>
	<20101120202044.283f1212@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Nov 20 Stefan Richter wrote:
> On May 30 Stefan Richter wrote:
> > Per IEEE 1394 clause 8.4.2.3, a contender for the IRM role shall check
> > whether the current IRM complies to 1394a-2000 or later.  If not force a
> > compliant node (e.g. itself) to become IRM.  This was implemented in the
> > older ieee1394 driver but not yet in firewire-core.
[...]
> 
> While this dealt with braindead Sony camcorder firmware, it apparently
> regressed with braindead Canon MV5i camcorder firmware.
> 
> https://bugzilla.redhat.com/show_bug.cgi?id=633260
> 
> The reporter said that applications don't recognize a device anymore
> and provided a kernel log with firewire-ohci debug option on.
> 
> This is the bus info block of the camcorder:
> 404  31333934  bus_name "1394"
> 408  e0648100  irmc 1, cmc 1, isc 1, bmc 0, cyc_clk_acc 100, max_rec 8 (512)
> 40c  00008500  company_id 000085     | CANON INC.
> 410  005eb597  device_id 00005eb597  | EUI-64 00008500005eb597
> 
> This are the software-triggered bus resets as seen in the reporter's
> log:
>   1. Roles: Linux = BM, Canon = root and IRM
>      Linux sets gap count = 5 and root-holdoff bit on camcorder,
>      resets the bus
>   2. Linux realizes that the camcorder isn't a 1394a IRM,
>      sets gap count = 5 and own root-holdoff bit, resets bus
>      Roles: Linux = root and IRM and BM
>   3. Canon resets the bus, no changes of node IDs and roles, but
>      gap count falls back to 63
>   4. Linux sets gap count = 5 and own root-holdoff bit, resets bus,
>      no changes of node IDs and roles
>   5. Canon resets bus, now it becomes root by this and gap count
>      falls back to 63
>      Roles: Linux = BM, Canon = root and IRM
>   6. see step 2
> 
> There the log stops but I guess this game repeats then.
> 
> Looks like we need to track bus reset history somehow to prevent bus
> reset loops due to braindead firmwares.  E.g.:
>   - count "IRM is not 1394a compliant, making local node... root"
>     events,
>   - if the number of nodes with active link changes, reset that count
>     to zero,
>   - if the count reaches a threshold (e.g. three or four), do not
>     attempt to wrestle the IRM role from the rogue node
> 
> I need to think more about it.  There is also the issue of gap count
> which a broken IRM might mess with.

I am now beginning to think that these reset loops were not caused by
firmware but were simply a matter of flaky hardware.

I received a Canon MV5i and tested it briefly by now.

  a) In one session I got repeated bus resets too but they happened in
  random intervals, with pauses between them that were seconds or even
  several minutes long.

  b) Another session went undisturbed for more than an hour.

https://bugzilla.redhat.com/show_bug.cgi?id=633260#c4

I will do more tests but so far it looks like Canon's firmware and our
drivers work just fine.
-- 
Stefan Richter
-=====-==-== ---= -==--
http://arcgraph.de/sr/



