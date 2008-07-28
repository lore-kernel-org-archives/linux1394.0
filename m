Subject: Re: [PATCH] firewire:queue the right number of data
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <48834500.2050507@s5r6.in-berlin.de>
References: <416453059.30160@ustc.edu.cn> <48834500.2050507@s5r6.in-berlin.de>
Date: Mon, 28 Jul 2008 00:03:50 -0700
Message-Id: <1217228630.13961.25.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, Mikael Pettersson <mikpe@it.uu.se>, JiSheng Zhang <jszhang3@mail.ustc.edu.cn>

On Sun, 2008-07-20 at 16:00 +0200, Stefan Richter wrote:
> I tested it now on i686, x86-64, and x86-64 with i686 userland, using 
> firecontrol and gscanbus.  As discussed, they got corrupted block read 
> responses on x86-64 and on x86-64 with i686 userland.  The patch fixes this.
> 
> I committed it to linux1394-2.6.git#fixes and intend to send it upstream 
> at the end of the week or so.  Thanks for spotting this bug.
> 

Very bad news folks:

libdc1394 has this same bug (using sizeof instead of offsetof), and in
fact depended on the kernel having this bug in order to work properly.
In short, if you fix the kernel, old versions of libdc1394 will break.
If you fix it in libdc1394 also, new versions of libdc1394 will break on
the old kernel.

Is this worth canceling the push to Linus until we figure out what to
do?

Here's the relevant snippet of code from libdc1394 (notice the improper
use of u.response.buffer instead of u.response.r.data):

int
_juju_await_response (platform_camera_t * cam, uint32_t * out, int num_quads)
{
    union {
        struct {
            struct fw_cdev_event_response r;
            __u32 buffer[out ? num_quads : 0];
        } response;
        struct fw_cdev_event_bus_reset reset;
    } u;
    int len, i;

    len = read (cam->fd, &u, sizeof u);
    if (len < 0) {
        dc1394_log_error("failed to read response for %s: %m",cam->filename);
        return -1;
    }

    switch (u.reset.type) {
    case FW_CDEV_EVENT_BUS_RESET:
        cam->generation = u.reset.generation;
        cam->node_id = u.reset.node_id;
        break;

    case FW_CDEV_EVENT_RESPONSE:
        if (u.response.r.rcode == 4)
            return -2; // retry if we get "resp_conflict_error"
        if (u.response.r.rcode != 0) {
            dc1394_log_debug ("response error, rcode 0x%x",
                    u.response.r.rcode);
            return -1;
        }
        for (i = 0; i < u.response.r.length/4 && i < num_quads && out; i++)
            out[i] = ntohl (u.response.buffer[i]);
        return 1;
    }

    return 0;
}


One way to partially address this problem is to bump the API version of
juju concurrent with this fix.  That way, at least new versions of
libdc1394 can detect whether the fix is in place and act accordingly.
Thus, the new version of libdc1394 would work with _all_ kernels.  Old
versions of libdc1394 would still be broken on new kernels, something we
could live with.

Thoughts?

-David




