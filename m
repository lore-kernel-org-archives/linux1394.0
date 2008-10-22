Message-ID: <48FF9C78.40406@joow.be>
Date: Wed, 22 Oct 2008 23:34:48 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: libavc1394 possible memory corruption
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Some more remarks...

the fcp_response struct is defined as:

struct fcp_response {
   quadlet_t data[MAX_RESPONSE_SIZE / sizeof(quadlet_t)];
   unsigned int length;
};

but, the handler writes it as follows:

int avc_fcp_handler(raw1394handle_t handle,
                     nodeid_t nodeid, int response,
                     size_t length, unsigned char *data)
{
   if (response && length > 3) {
     struct fcp_response *fr = raw1394_get_userdata(handle);
		
     /* if not interim, then shut down fcp handler asap to
        minimize overlapped fcp transactions */
     if (AVC1394_MASK_RESPONSE( ntohl( ((quadlet_t*)data)[0] ) ) != 
AVC1394_RESPONSE_INTERIM)
       raw1394_stop_fcp_listen(handle);

     if (fr->length == 0) {
       if ( *((quadlet_t*)data) != 0 )
         fr->length = (length + sizeof(quadlet_t) - 1) / sizeof(quadlet_t);
       else
         fr->length = 0;
       memcpy(fr->data, data, length);
     }
   }
   return 0;
}


IOW: if the device sends more than MAX_RESPONSE_SIZE / sizeof(quadlet_t) 
quadlets, there will be a buffer overrun. The length should be checked.

The MAX_RESPONSE_SIZE is defined as 512 bytes which is IMHO not 
sufficient. I have devices that send more. The AV/C general command set 
spec only gives a max len for the command frames (512), but not for the 
response frames.

Greets,

Pieter



