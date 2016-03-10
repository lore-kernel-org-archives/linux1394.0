Subject: Re: [PATCH] firewire: fix updating node_id and generation during bus
	reset storm
References: <1449581912-30676-1-git-send-email-ralf.moder@hbm.com>
	<325B3E75D032E249BCDC6D4149AE6778123BFB2F@hbmdax11.hbm.com>
From: Ralf Moder <ralf.moder@mailbox.org>
Message-ID: <56E14220.7000208@mailbox.org>
Date: Thu, 10 Mar 2016 10:45:04 +0100
MIME-Version: 1.0
In-Reply-To: <325B3E75D032E249BCDC6D4149AE6778123BFB2F@hbmdax11.hbm.com>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Stefan,

did you have already times to look at our patch below? What do you think
about our solution?

Regards

Ralf Moder

Am 10.03.2016 um 10:38 schrieb Moder, Ralf:
>
>> -----Original Message-----
>> From: Ralf Moder [mailto:ralf.moder@hbm.com]
>> Sent: Tuesday, December 08, 2015 2:39 PM
>> To: linux1394-devel@lists.sourceforge.net
>> Cc: stefanr@s5r6.in-berlin.de; Moder, Ralf; Ralf Moder; Mario Molitor
>> Subject: [PATCH] firewire: fix updating node_id and generation during bus
>> reset storm
>>
>> In the case of a busreset storm it may happen that two or more
>> fw_devices are created, all pointing to the same node. In rare cases
>> it is possible, that one of these devices is revived before the release
>> of the other devices has finished (fw_device_release has not been
>> called). But during release (fw_device_release) the pointer of the
>> node to its associated device is set to NULL
>> (device->node->data = NULL;).
>>
>> Now, when a FW_NODE_UPDATED event (in
>> case of a bus reset) is generated for this node, checking the node
>> pointer to its fw_device fails and nor the node_id neither the
>> generation for the device and hischilds (which still exists) are being
>> updated. The solution to this problem is creating a new fw_device with
>> "goto create;" (in case of FW_NODE_UPDATED and node-pointer to
>> device == NULL). In fw_device_init the old fw_device is now revived,
>> the node gets its pointer to fw_device again and node_id and generation
>> (for this fw_device and his children) are brought up to date.
>>
>> Signed-off-by: Ralf Moder <muadib1968@mailbox.org>
>> Signed-off-by: Mario Molitor <mario.molitor@email.de>
>> ---
>> drivers/firewire/core-device.c | 2 +-
>> 1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/drivers/firewire/core-device.c b/drivers/firewire/core-device.c
>> index f9e3aee..cb4c3d5 100644
>> --- a/drivers/firewire/core-device.c
>> +++ b/drivers/firewire/core-device.c
>> @@ -1288,7 +1288,7 @@ void fw_node_event(struct fw_card *card, struct
>> fw_node *node, int event)
>> 	case FW_NODE_UPDATED:
>> 		device = node->data;
>> 		if (device == NULL)
>> -			break;
>> +			goto create;
>>
>> 		device->node_id = node->node_id;
>> 		smp_wmb();  /* update node_id before generation */
>> --
>> 1.9.1
>>
>>
>> Hottinger Baldwin Messtechnik GmbH, Im Tiefen See 45, 64293 Darmstadt,
>> Germany | www.hbm.com
>>
>> Registered as GmbH (German limited liability corporation) in the commercial
>> register at the local court of Darmstadt, HRB 1147
>> Company domiciled in Darmstadt | Managing Director: Andreas Huellhorst |
>> Chairman of the board: Eoghan O'Lionaird
>>
>> Als Gesellschaft mit beschraenkter Haftung eingetragen im Handelsregister
>> des Amtsgerichts Darmstadt unter HRB 1147
>> Sitz der Gesellschaft: Darmstadt | Geschaeftsfuehrung: Andreas Huellhorst |
>> Aufsichtsratsvorsitzender: Eoghan O'Lionaird
>>
>> The information in this email is confidential. It is intended solely for the
>> addressee. If you are not the intended recipient, please let me know and
>> delete this email.
>>
>> Die in dieser E-Mail enthaltene Information ist vertraulich und lediglich fuer
>> den Empfaenger bestimmt. Sollten Sie nicht der eigentliche Empfaenger sein,
>> informieren Sie mich bitte kurz und loeschen diese E-Mail.




