From: Matthias Haenel <mhaenel@baumeroptronic.de>
Subject: [PATCH] asynchronous packet queue size restriction
MIME-Version: 1.0
Content-Disposition: inline
Content-Type: Multipart/Mixed;
  boundary="Boundary-00=_5hz8CZV63DwCurQ"
Message-Id: <200508051159.22055.mhaenel@baumeroptronic.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug  5 02:55:21 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--Boundary-00=_5hz8CZV63DwCurQ
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hello,

it's been a long time when we were discussing the dropping=20
mechanism for asynchronous packages=20=20
( http://marc.theaimsgroup.com/?l=3Dlinux1394-devel&m=3D112119818731187&w=
=3D2 )
and now I split up the part drop packets and made it a bit more usable=20
in the kernel config. I replaced the bool switch with a int that maybe used
to tune the async queue.  This is the first place where we may drop=20
these async packets. I will have a look in ieee1394_core to bounce the
packet in a lower level. The patch isn't wrong in all cases since isochrono=
us
transfer in raw1394 has a similar mechnism to drop the packets. Unfortunale=
tly
the user doesn't have the possibility to tune the size for iso packets.

best regards
Matthias
--=20
_________________________________
 =A0
Dipl.-Inf. Matthias H=E4nel
www.baumeroptronic.de

--Boundary-00=_5hz8CZV63DwCurQ
Content-Type: text/x-diff;
  charset="iso-8859-1";
  name="async_queue_size.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename="async_queue_size.diff"

diff ./ieee1394_orig/Kconfig ./ieee1394/Kconfig
171a172,183
> config IEEE1394_RAWIO_ASYNC_QUEUE_SIZE
> 	int "Size of the asynchronous receive queue"
> 	depends on IEEE1394_RAWIO
> 	default "32"
> 	help    
> 	  This restricts the asynchronous receive queue to the given value. The 
> 	  value is given in MegaByte. Attention this value may cause packet
> 	  dropping and therefore data loss! To disable this feature set this 
> 	  value to 0.
> 	
> 	  If you are unsure leave it 32.
> 
diff ./ieee1394_orig/raw1394.c ./ieee1394/raw1394.c
79a80,84
> #if CONFIG_IEEE1394_RAWIO_ASYNC_QUEUE_SIZE
> static atomic_t arm_buffer_size;
> static const int arm_buffer_max = CONFIG_IEEE1394_RAWIO_ASYNC_QUEUE_SIZE * 1024 * 1024; 	/* in MB */
> #endif
> 
121a127,129
> #if CONFIG_IEEE1394_RAWIO_ASYNC_QUEUE_SIZE
> 	struct arm_request  *arm_req = NULL;
> #endif	
127a136,141
> #if CONFIG_IEEE1394_RAWIO_ASYNC_QUEUE_SIZE
> 		arm_req  = (struct arm_request *) ((byte_t *)(req->data) +
> 	                    (sizeof (struct arm_request_response)));					            	    
> 		if(atomic_read(&arm_buffer_size)>0)
> 		    atomic_sub(arm_req->buffer_length, &arm_buffer_size);
> #endif	
1054a1069,1077
> 	       
> #if CONFIG_IEEE1394_RAWIO_ASYNC_QUEUE_SIZE
> 	// arm drop packages	
> 	if ((atomic_read(&arm_buffer_size) + length) > arm_buffer_max) {
> 	        HPSB_INFO("dropped arm_write request");
> 	        return RCODE_DATA_ERROR;
> 	}
> #endif
> 	
1124a1148,1153
> 		
> #if CONFIG_IEEE1394_RAWIO_ASYNC_QUEUE_SIZE
> 		// data block added
> 		atomic_add(length, &arm_buffer_size);
> #endif
> 		
1851a1881,1884
> 	
> #if CONFIG_IEEE1394_RAWIO_ASYNC_QUEUE_SIZE
>         atomic_set(&arm_buffer_size, 0);
> #endif
2928c2961,2964
< 
---
> #if CONFIG_IEEE1394_RAWIO_ASYNC_QUEUE_SIZE
> 	HPSB_INFO("raw1394: asynchronous receive queue restricted to %d MB!", CONFIG_IEEE1394_RAWIO_ASYNC_QUEUE_SIZE);
> 	atomic_set(&arm_buffer_size, 0);
> #endif 

--Boundary-00=_5hz8CZV63DwCurQ--



