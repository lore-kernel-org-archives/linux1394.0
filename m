Message-ID: <6fc1589a0503250118155d11d5@mail.gmail.com>
From: Richard Kuo <richkuo@gmail.com>
Reply-To: Richard Kuo <richkuo@gmail.com>
Subject: libraw1394 document/implementation confliction
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 25 01:19:30 2005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi

Thanks for your efforts first in doing a great library like libraw1394.

Please see the below API copied from the libraw1394 source code.
The length in the comments says that it's descripted in qualets.
However, the implementation seems to treat it as in byte.
I guess it's a problem.

Thanks for your answering in advance.

Richard

==============================================================

/**
 * raw1394_read - send async read request to a node and wait for response.
 * @handle: libraw1394 handle
 * @node: target node
 * @addr: address to read from
 * @length: amount of data to read in quadlets
 * @buffer: pointer to buffer where data will be saved
 *
 * This does the complete transaction and will return when it's finished.  It
 * will call raw1394_loop_iterate() as often as necessary, return values of
 * handlers called will be therefore lost.
 *
 * Returns: 0 on success or -1 on failure (sets errno)
 **/
int raw1394_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
                 size_t length, quadlet_t *buffer);


int raw1394_start_read(struct raw1394_handle *handle, nodeid_t node,
                       nodeaddr_t addr, size_t length, quadlet_t *buffer,
                       unsigned long tag)
{
        struct raw1394_request req;

        CLEAR_REQ(&req);

        req.type = RAW1394_REQ_ASYNC_READ;
        req.generation = handle->generation;
        req.tag = tag;

        req.address = ((__u64)node << 48) | addr;
        req.length = length;
        req.recvb = ptr2int(buffer);

        return (int)write(handle->fd, &req, sizeof(req));
}



