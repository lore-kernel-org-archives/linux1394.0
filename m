Message-ID: <4288B198.7050308@esat.kuleuven.ac.be>
From: Pieter Palmers <ppalmers@esat.kuleuven.ac.be>
MIME-Version: 1.0
Subject: libavc1394 endianness bug
Content-Type: multipart/mixed;
 boundary="------------070106050900080700040703"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 16 07:43:10 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Freebob-devel <Freebob-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------070106050900080700040703
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Dan,

I've discovered what I believe to be a bug in libavc1394, 
avc1394_transaction_block. When doing the endianness conversion, the 
library assumes that the response is as long as the command, which isn't 
always true, especially when dealing with descriptors. See attached 
patch for details.

I know that I've encountered this problem a few monts ago, but didn't 
realise where it was coming from. I built the freebob code in a 
trial-and-error way that worked around these endianness oddities. When 
applying the patch, this code breaks. Every program that uses responses 
larger than the request, and works will be broken. I don't know if there 
are many...

Greets,

Pieter




--------------070106050900080700040703
Content-Type: text/x-patch;
 name="length_bug.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="length_bug.patch"

Index: libavc1394/avc1394_internal.c
===================================================================
RCS file: /cvsroot/libavc1394/libavc1394/libavc1394/avc1394_internal.c,v
retrieving revision 1.4
diff -r1.4 avc1394_internal.c
27a28
> unsigned int g_fcp_response_length;
71c72
< 		if ( *((quadlet_t*)data) != 0 ) 
---
> 		if ( *((quadlet_t*)data) != 0 ) {
72a74,81
> 			g_fcp_response_length=length/sizeof(quadlet_t);
> 			/* check if floor'ed*/
> 			if(g_fcp_response_length*sizeof(quadlet_t)<length) {
> 				g_fcp_response_length+1;
> 			}
> 		} else {
> 			g_fcp_response_length=0;
> 		}
Index: libavc1394/avc1394_simple.c
===================================================================
RCS file: /cvsroot/libavc1394/libavc1394/libavc1394/avc1394_simple.c,v
retrieving revision 1.12
diff -r1.12 avc1394_simple.c
52a53
> extern unsigned int g_fcp_response_length;
174c175
< 				ntohl_block(response, len);
---
> 				ntohl_block(response, g_fcp_response_length);
186c187
< 						ntohl_block(response, len);
---
> 						ntohl_block(response, g_fcp_response_length);

--------------070106050900080700040703--



