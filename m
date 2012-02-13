Subject: Re: [PATCH 06/13] firewire-sbp-target: Add sbp_fabric.{c,h}
Mime-Version: 1.0 (Apple Message framework v1257)
From: Chris Boot <bootc@bootc.net>
In-Reply-To: <1329138360.9333.399.camel@haakon2.linux-iscsi.org>
Date: Mon, 13 Feb 2012 14:01:12 +0000
Message-Id: <337FFBD7-6B4A-41CA-BB57-6038C935B5BF@bootc.net>
References: <4E4BD560.4010806@bootc.net>
	<1328989452-20921-1-git-send-email-bootc@bootc.net>
	<1328989452-20921-7-git-send-email-bootc@bootc.net>
	<1329138360.9333.399.camel@haakon2.linux-iscsi.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Nicholas A. Bellinger" <nab@linux-iscsi.org>
Cc: linux1394-devel@lists.sourceforge.net, target-devel@vger.kernel.org, linux-kernel@vger.kernel.org, stefanr@s5r6.in-berlin.de, agrover@redhat.com

On 13 Feb 2012, at 13:06, Nicholas A. Bellinger wrote:

> On Sat, 2012-02-11 at 19:44 +0000, Chris Boot wrote:
>> This serves as further glue between the target framework and SBP-2, in
>> this case dealing with SCSI command submission and data in/out.
>>=20
>> Signed-off-by: Chris Boot <bootc@bootc.net>
>> Cc: Andy Grover <agrover@redhat.com>
>> Cc: Clemens Ladisch <clemens@ladisch.de>
>> Cc: Nicholas A. Bellinger <nab@linux-iscsi.org>
>> Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>
>> ---
>> drivers/target/sbp/sbp_fabric.c |  321 +++++++++++++++++++++++++++++++++=
++++++
>> drivers/target/sbp/sbp_fabric.h |   32 ++++
>> 2 files changed, 353 insertions(+), 0 deletions(-)
>> create mode 100644 drivers/target/sbp/sbp_fabric.c
>> create mode 100644 drivers/target/sbp/sbp_fabric.h
>>=20
>> diff --git a/drivers/target/sbp/sbp_fabric.c b/drivers/target/sbp/sbp_fa=
bric.c
>> new file mode 100644
>> index 0000000..edc6fda
>> --- /dev/null
>> +++ b/drivers/target/sbp/sbp_fabric.c

<snip>

>> +int sbp_new_cmd(struct se_cmd *se_cmd)
>> +{
>> +	struct sbp_target_request *req =3D container_of(se_cmd,
>> +			struct sbp_target_request, se_cmd);
>> +	int ret;
>> +
>> +	ret =3D transport_generic_allocate_tasks(se_cmd, req->cmd_buf);
>> +	if (ret)
>> +		return ret;
>> +
>> +	return transport_generic_map_mem_to_cmd(se_cmd, NULL, 0, NULL, 0);
>> +}
>> +
>=20
> Because sbp_scsi_cmnd.c:sbp_handle_command() is using the new
> target_submit_cmd() logic, target-core will not be calling
> TFO->new_cmd_map() -> sbp_new_cmd() for setup here.
>=20
> Go ahead and drop this now.

So I can just set TFO->new_cmd_map to NULL?

>> +
>> +u32 sbp_get_task_tag(struct se_cmd *se_cmd)
>> +{
>> +	struct sbp_target_request *req =3D container_of(se_cmd,
>> +			struct sbp_target_request, se_cmd);
>> +
>> +	/* only used for printk and family? */
>> +	return (u32)req->orb_pointer;
>> +}
>> +
>=20
> So an the ABORT_TASK TMR patches use TFO->get_task_tag() to locate a
> referenced tag to locate the se_cmd descriptor.  Since we don't
> support TMRs yet in sbp, this value will only be used for informational
> purposes.

I'd like to support ABORT_TASK and friends at some point. The problem I see=
 here though is that tags in SBP-2/3 are 48-bits wide (the ORB address in t=
he initiator node's memory), and the target framework seems to use a u32 fo=
r this. SAM-3 Section 4.11 seems to say "A task tag is a value that is comp=
osed of up to 64 bits" so it might be worth getting that changed in the tar=
get framework?

<snip>

Thanks for taking a look.

Chris

--=20
Chris Boot
bootc@bootc.net




