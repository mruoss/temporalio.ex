defmodule Temporal.Api.Sdk.V1.StreamRef do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.sdk.v1.StreamRef",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :id, 1, type: :string
  field :store, 2, type: :string
end

defmodule Temporal.Api.Sdk.V1.CreateStreamRequest do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.sdk.v1.CreateStreamRequest",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :new_stream_ref, 1, type: Temporal.Api.Sdk.V1.StreamRef, json_name: "newStreamRef"

  field :id_conflict_policy, 2,
    type: Temporal.Api.Enums.V1.StreamIdConflictPolicy,
    json_name: "idConflictPolicy",
    enum: true
end

defmodule Temporal.Api.Sdk.V1.CreateStreamResponse do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.sdk.v1.CreateStreamResponse",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :stream_ref, 1, type: Temporal.Api.Sdk.V1.StreamRef, json_name: "streamRef"
  field :created, 2, type: :bool
end

defmodule Temporal.Api.Sdk.V1.AppendRecordsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.sdk.v1.AppendRecordsRequest",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :stream_ref, 1, type: Temporal.Api.Sdk.V1.StreamRef, json_name: "streamRef"
  field :producer, 2, type: Temporal.Api.Stream.V1.Producer
  field :records, 3, repeated: true, type: Temporal.Api.Stream.V1.AppendRecord
end

defmodule Temporal.Api.Sdk.V1.ReadRecordsRequest do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.sdk.v1.ReadRecordsRequest",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :stream_ref, 1, type: Temporal.Api.Sdk.V1.StreamRef, json_name: "streamRef"
  field :after_offset, 2, type: :bytes, json_name: "afterOffset"
  field :max_records, 3, type: :int32, json_name: "maxRecords"
  field :max_bytes, 4, type: :int64, json_name: "maxBytes"
  field :wait, 5, type: Google.Protobuf.Duration
end

defmodule Temporal.Api.Sdk.V1.DescribeStreamRequest do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.sdk.v1.DescribeStreamRequest",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :stream_ref, 1, type: Temporal.Api.Sdk.V1.StreamRef, json_name: "streamRef"
end
