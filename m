From: =?ISO-8859-1?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-1?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <543010839.20041003150956@php-site.de>
Subject: Re: Any examples of using ARM? Was: Can a firewire device write to      local memory?
In-Reply-To: <3346.10.0.0.66.1096759367.squirrel@10.0.0.66>
References: <32897.10.0.0.148.1096727354.squirrel@10.0.0.148>
 <1978282980.20041002192756@php-site.de>
 <3346.10.0.0.66.1096759367.squirrel@10.0.0.66>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct  3 06:12:01 2004
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Brian Wagener <brian@forceconstant.com>

Hello Brian,

Attachments: <none>
Sunday, October 3, 2004, 1:22:47 AM, you wrote:

> Yes this device is not IIDC compatable, and yes this ARM is exactly what I
> need, I didn't know about it since it is undocumented.
Unfortunately, it's almost undocumented. I wanted to write some docs
about this. Actually, I didn't have enough time for it.
Cristoph Weish wrote some testtools for the ARM features
http://www.ict.tuwien.ac.at/ieee1394/libraw1394-demo-20020719.tar.gz
You will probably need some tiny modifications to get it working
with a current libraw1394. You may search the list archive for
my questions about this feature.

> So I know what I
> need to do now is if anyone has any examples of its use.  What I need to
> do is.

> 1) Create a arm_tag_handler to call a callback function when the address
> is written to.
you will need a function of this type:

int arm_callback (raw1394handle_t handle,
        struct arm_request_response *arm_req_resp,
        unsigned int requested_length,
        void *pcontext, byte_t request_type)

> 2) Call raw1394_arm_register() to allocate the space in kernel.
It allocates the kernel memory.

> 3) Call iterate_loop in the event loop of the program.
every time a tiny memory block was written (probably between 1k-4k)
you will get a arm_callback call. If you like the whole buffer you
would need the function called raw1394_get_buf() (thanks to Alex
Neundorf).

> 4) And when the callback gets activated, call raw1394_get_buf() to copy
> data from kernel space to local space.
It is always copies from kernel to user space mmap is not available by
now. I tried once but it puzzled the whole kernel buffer list so ISO
wasn't available anymore.

> Do you think I will have any problems allocating 2MB of space?
No problem I use this procedure with more than 5 MB's.

Since your DigiCam uses asynchronous transfer. What type of camera
is it? I am not aware of any asynchronous digi cams. Are you willing
to share your implementation with the public?

best regards
Matthias







