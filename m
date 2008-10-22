Date: Thu, 23 Oct 2008 01:10:40 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: libavc1394 possible memory corruption
In-Reply-To: <48FF9C78.40406@joow.be>
Message-ID: <tkrat.414c02eb519509ee@s5r6.in-berlin.de>
References: <48FF9C78.40406@joow.be>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On 22 Oct, Pieter Palmers wrote:
> if the device sends more than MAX_RESPONSE_SIZE / sizeof(quadlet_t) 
> quadlets, there will be a buffer overrun. The length should be checked.
> 
> The MAX_RESPONSE_SIZE is defined as 512 bytes which is IMHO not 
> sufficient. I have devices that send more. The AV/C general command set 
> spec only gives a max len for the command frames (512), but not for the 
> response frames.

IEEE 1394a-2000 clause 8.3.2.4 specifies the size of the FCP_RESPONSE
register as 512 bytes.

The kernel checks this in drivers/ieee1394/csr.c:

static int write_fcp(struct hpsb_host *host, int nodeid, int dest,
		     quadlet_t *data, u64 addr, size_t length, u16 flags)
{
        int csraddr = addr - CSR_REGISTER_BASE;

        if (length > 512)
                return RCODE_TYPE_ERROR;

        switch (csraddr) {
        case CSR_FCP_COMMAND:
                highlevel_fcp_request(host, nodeid, 0, (u8 *)data, length);
                break;
        case CSR_FCP_RESPONSE:
                highlevel_fcp_request(host, nodeid, 1, (u8 *)data, length);
                break;
        default:
                return RCODE_TYPE_ERROR;
        }

        return RCODE_COMPLETE;
}

This is ieee1394's address range handler for IEEE 1394 write requests
which received for the two FCP CSRs.  I.e. request packets which are
bigger than 512 bytes or whose offset is not exactly aligned to either
FCP_COMMAND or FCP_RESPONSE is discarded and responded to with an error
rcode.  (Maybe this should rather be an address error instead of a type
error, but never mind.)
-- 
Stefan Richter
-=====-==--- =-=- =-===
http://arcgraph.de/sr/




