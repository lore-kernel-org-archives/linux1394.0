Message-ID: <4BD09999.1030204@s5r6.in-berlin.de>
Date: Thu, 22 Apr 2010 20:46:49 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394] Fixed stale reset data when driver doesn't
	send	bus reset
References: <1271953338-5014-1-git-send-email-phurley@charter.net>
In-Reply-To: <1271953338-5014-1-git-send-email-phurley@charter.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <phurley@charter.net>
Cc: linux1394-devel@lists.sourceforge.net

Peter Hurley wrote:
> When the kernel driver discovers skipped bus generations, it doesn't send
> bus resets to the clients (the /dev nodes have been destroyed).

Not generally.  Normally fw-core retains a device that is pending for
removal.  If it discovers a "new" device that matches an old one in the
to-delete queue, it revives the old device.  This is fully transparent
to upper layers (kernel drivers and usermode drivers alike).

A devices, and consequently its character device file, is only destroyed
and a new one created due to skipped bus generations if no matching
"new" device has been discovered within 2 seconds after the very last
bus reset.

> Here's a
> log showing the kernel event sequence:
> 
> << unplugged cable >>
> 
> firewire_ohci: 1 selfIDs, generation 77, local node ID ffc0
> firewire_ohci: selfID 0: 807f8852, phy 0 [--.] S400 gc=63 +0W Lci
> 
> << plugged cable back in >>
> 
> firewire_ohci: 2 selfIDs, generation 79, local node ID ffc0
> firewire_ohci: selfID 0: 807f8890, phy 0 [p-.] S400 gc=63 +0W Lc
> firewire_ohci: selfID 0: 817f8cd6, phy 1 [c--] S400 gc=63 -3W Lci
> firewire_core: skipped bus generations, destroying all nodes
> firewire_ohci: 2 selfIDs, generation 80, local node ID ffc0
> firewire_ohci: selfID 0: 80458890, phy 0 [p-.] S400 gc=5 +0W Lc
> firewire_ohci: selfID 0: 81458cd6, phy 1 [c--] S400 gc=5 -3W Lci
> firewire_core: BM lock failed, making local node (ffc0) root.
> firewire_core: phy config: card 0, new root=ffc0, gap_count=5
> firewire_ohci: 2 selfIDs, generation 81, local node ID ffc1
> firewire_ohci: selfID 0: 80458c94, phy 0 [p--] S400 gc=5 -3W Lc
> firewire_ohci: selfID 0: 814588d2, phy 1 [c-.] S400 gc=5 +0W Lci
> firewire_ohci: 2 selfIDs, generation 82, local node ID ffc0
> firewire_ohci: selfID 0: 80458890, phy 0 [p-.] S400 gc=5 +0W Lc
> firewire_ohci: selfID 0: 81458cd6, phy 1 [c--] S400 gc=5 -3W Lci
> firewire_core: BM lock failed, making local node (ffc0) root.
> firewire_core: phy config: card 0, new root=ffc0, gap_count=5
> firewire_ohci: 2 selfIDs, generation 83, local node ID ffc1
> firewire_ohci: selfID 0: 80458c94, phy 0 [p--] S400 gc=5 -3W Lc
> firewire_ohci: selfID 0: 814588d2, phy 1 [c-.] S400 gc=5 +0W Lci
> firewire_core: BM lock failed, making local node (ffc1) root.
> firewire_core: created device fw0: GUID 0800460301c2d69e, S400, 2 config ROM retries
> firewire_core: created device fw1: GUID 00053d00807ac5b4, S400, 2 config ROM retries
> 
> Both machines were running 2.6.33.

Why was the local node lost at all?  Even if the burst of resets goes on
for an hour and a half, it should be rediscovered after the last reset
in the reset series and reinstated instead of "created...".

> (It's moderately amusing seeing all
> the bus resets as each juju node ruthlessly tries to bus-master).

Well, then there is a bug in the BM work.  Perhaps in conjunction with
the "destroying all nodes" situation which didn't exist when the BM work
was implemented.

> This patch to libraw1394 updates its internal data when getting the inotify.

Is this actually about libraw1394 not handling node removal correctly yet?

> There's also a minor fix to update the local_device field on bus reset.

In the future, please submit independent fixes separately.

> =============================================
> 
> Under certain circumstances, the kernel driver doesn't send a bus
> reset event. For example, when a bus reset generation has been skipped,
> the kernel driver deletes all nodes and rebuilds the bus tree. To catch
> these cases, the current bus state is updated during inotify handling
> (when the /dev node has been added).

(As I said, this is not about skipped bus generations.  There is nothing
about skipped bus generations in themselves that libraw1394 should have
to worry about.  What libraw1394 needs to handle (but is still buggy in
this regard) is when nodes are removed.)

> ---
>  src/fw.c |   29 +++++++++++++++++++++++++++++
>  1 files changed, 29 insertions(+), 0 deletions(-)
> 
> diff --git a/src/fw.c b/src/fw.c
> index d525ac9..8527c7b 100644
> --- a/src/fw.c
> +++ b/src/fw.c
> @@ -284,6 +284,7 @@ handle_device_event(raw1394handle_t handle,
>  		if (u->bus_reset.node_id != u->bus_reset.local_node_id)
>  			return 0;
>  
> +		fwhandle->local_device = &fwhandle->devices[i];
>  		memcpy(&fwhandle->reset, &u->bus_reset, sizeof fwhandle->reset);
>  		return fwhandle->bus_reset_handler(handle,
>  						 u->bus_reset.generation);
> @@ -388,6 +389,16 @@ handle_inotify(raw1394handle_t handle, struct epoll_closure *ec,
>  		return -1;
>  	}
>  
> +	if (reset.node_id != reset.local_node_id)
> +		return 0;
> +	
> +	fwhandle->local_device = &fwhandle->devices[i];
> +
> +	if (fwhandle->generation != reset.generation) {
> +		memcpy(&fwhandle->reset, &reset, sizeof(reset));
> +		return fwhandle->bus_reset_handler(handle, reset.generation);
> +	}
> +
>  	return 0;
>  }
> 

And what happens if the client is not permitted to access the local
node's /dev/fw?
-- 
Stefan Richter
-=====-==-=- -=-- =-==-
http://arcgraph.de/sr/



