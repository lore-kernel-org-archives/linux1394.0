Date: Sun, 11 Jan 2009 22:50:48 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH libraw1394 2/3] Use new iso resource allocation ioctls
In-Reply-To: <tkrat.f2f051047cc81ce7@s5r6.in-berlin.de>
Message-ID: <tkrat.d81bd6923d099f7f@s5r6.in-berlin.de>
References: <tkrat.0ce263ceb0321f31@s5r6.in-berlin.de>
	<tkrat.f2f051047cc81ce7@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> This allows raw1394_bandwidth_modify() and raw1394_channel_modify()
> to work on juju without write access to the IRM's character device file.
> 
> If either the build-time requirement of firewire-cdev header ABI >= v.2
> or the runtime requirement of firewire-core ABI >= v.2 is not satisfied,
> the code falls back to transactions to the IRM as before.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> 
> I tested it with an ad-hoc libraw1394 client, will send it in a follow-up.

It's mindnumbingly dull, but here it is:

#include <arpa/inet.h>
#include <libraw1394/csr.h>
#include <libraw1394/raw1394.h>
#include <stdio.h>

static void print_csrs(raw1394handle_t handle)
{
	nodeid_t irm = raw1394_get_irm_id(handle);
	nodeaddr_t a1 = CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE;
	nodeaddr_t a2 = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI;
	nodeaddr_t a3 = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
	quadlet_t q1, q2, q3;

	if (raw1394_read(handle, irm, a1, sizeof q1, &q1) ||
	    raw1394_read(handle, irm, a2, sizeof q2, &q2) ||
	    raw1394_read(handle, irm, a3, sizeof q3, &q3))
		perror("can't read CSRs");
	else
		printf("bandwidth_available:    %08x\n"
		       "channels_available_hi:  %08x\n"
		       "channels_available_lo:  %08x\n",
		       ntohl(q1), ntohl(q2), ntohl(q3));
}

static void modify_csrs(raw1394handle_t handle, enum raw1394_modify_mode mode)
{
	if (raw1394_bandwidth_modify(handle, 10, mode))
		perror("can't modify bandwidth_available");
	else if (raw1394_channel_modify(handle, 17, mode))
		perror("can't modify channels_available_hi");
	else if (raw1394_channel_modify(handle, 57, mode))
		perror("can't modify channels_available_lo");
	else
		printf("iso resource modification OK\n");
}

int main(int argc, char **argv)
{
	raw1394handle_t handle;

	handle = raw1394_new_handle_on_port(0);
	if (!handle) {
		perror("couldn't get handle");
		return -1;
	}

	printf("%d nodes on bus, local ID is %x, IRM is %x\n",
	       raw1394_get_nodecount(handle),
	       raw1394_get_local_id(handle),
	       raw1394_get_irm_id(handle));

	print_csrs(handle);
	modify_csrs(handle, RAW1394_MODIFY_ALLOC);
	print_csrs(handle);
	modify_csrs(handle, RAW1394_MODIFY_FREE);
	print_csrs(handle);

	return 0;
}

-- 
Stefan Richter
-=====-==--= ---= -=-==
http://arcgraph.de/sr/




