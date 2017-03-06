Subject: Re: [Xen-devel] [PATCH 29/29] drivers, xen: convert grant_map.users
	from atomic_t to refcount_t
References: <1488810076-3754-1-git-send-email-elena.reshetova@intel.com>
	<1488810076-3754-30-git-send-email-elena.reshetova@intel.com>
From: Boris Ostrovsky <boris.ostrovsky@oracle.com>
Message-ID: <99270126-7751-eed0-5efa-fc695ff3be25@oracle.com>
Date: Mon, 6 Mar 2017 11:58:59 -0500
MIME-Version: 1.0
In-Reply-To: <1488810076-3754-30-git-send-email-elena.reshetova@intel.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Elena Reshetova <elena.reshetova@intel.com>, gregkh@linuxfoundation.org
Cc: peterz@infradead.org, linux-pci@vger.kernel.org, target-devel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, devel@driverdev.osuosl.org, linux-s390@vger.kernel.org, linux-scsi@vger.kernel.org, linux-serial@vger.kernel.org, fcoe-devel@open-fcoe.org, Hans Liljestrand <ishkamiel@gmail.com>, open-iscsi@googlegroups.com, linux-media@vger.kernel.org, Kees Cook <keescook@chromium.org>, linux-raid@vger.kernel.org, linux-bcache@vger.kernel.org, xen-devel@lists.xenproject.org, David Windsor <dwindsor@gmail.com>, Juergen Gross <jgross@suse.com>, netdev@vger.kernel.org, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, devel@linuxdriverproject.org

On 03/06/2017 09:21 AM, Elena Reshetova wrote:
> refcount_t type and corresponding API should be
> used instead of atomic_t when the variable is used as
> a reference counter. This allows to avoid accidental
> refcounter overflows that might lead to use-after-free
> situations.
>
> Signed-off-by: Elena Reshetova <elena.reshetova@intel.com>
> Signed-off-by: Hans Liljestrand <ishkamiel@gmail.com>
> Signed-off-by: Kees Cook <keescook@chromium.org>
> Signed-off-by: David Windsor <dwindsor@gmail.com>
> ---
>  drivers/xen/gntdev.c | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)

Reviewed-by: Boris Ostrovsky <boris.ostrovsky@oracle.com>






