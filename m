From: Dan Dennedy <dan@dennedy.org>
Subject: Re: libraw1394: access to iso cycle counter?
References: <200604110201.k3B21Hc4031878@auster.physics.adelaide.edu.au>
In-Reply-To: <200604110201.k3B21Hc4031878@auster.physics.adelaide.edu.au>
MIME-Version: 1.0
Message-Id: <200604111827.58706.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 11 18:29:00 2006
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jonathan Woithe <jwoithe@localhost>

On Monday 10 April 2006 7:01 pm, Jonathan Woithe wrote:
> Hi guys
>
> Another libraw1394 question: is it possible for userspace to gain access
> to the *current* value of the iso cycle timer?

with libraw1394, you can perform a read against the local node id using, 
quadlet_t buf;
raw1394_read(handle, raw1394_get_local_id(handle), CSR_REGISTER_BASE | 
CSR_CYCLE_TIME, 1, &buf);

Also, the iso callbacks provide a cycle count, that can be useful for certain 
things. I think reviewing the libiec61883 source code may be very helpful for 
you to understand how to use libraw1394 ARM and iso.

-- 
+-DRD-+



